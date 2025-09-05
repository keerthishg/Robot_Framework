pipeline {
    agent any

    triggers {
        cron('0 23 * * *') // 11:55 AM CDT
    }

    parameters {
        choice(
            name: 'ENVIRONMENT',
            choices: ['dev', 'staging', 'prod'],
            description: 'Select the environment type'
        )
        choice(
            name: 'DEV_NUMBER',
            choices: ['269', '270'],
            description: 'Dev environment number'
        )
        string(
            name: 'INCLUDE_TYPE',
            defaultValue: '--file',
            description: 'Type of argument to pass to robot (e.g., --include, --test, --file)'
        )
        string(
            name: 'INCLUDE_VALUE',
            defaultValue: 'MSIG/E2E.robot',
            description: 'Value for the argument (e.g., E2E-Reject, TestName, filename.robot)'
        )
        choice(
            name: 'ENABLE_SCREENSHOT',
            choices: ['false', 'true'],
            description: 'Enable or disable screenshots (true/false)'
        )
        string(
            name: 'BRANCH',
            defaultValue: 'main',
            description: 'The git branch to build'
        )
    }

    environment {
        DOCKER_IMAGE = 'robot-tests-runner:latest'
        // Environment-specific URLs
        DEV_URL = "https://dev-${params.DEV_NUMBER}.convr.in/#!/admin/users/list"
        STAGING_URL = 'https://staging.convr.io/#!/admin/users/list'
        PROD_URL = 'https://prod.convr.in/#!/admin/users/list'
        
        // Set the actual URL based on environment selection
        ENV_URL = "${params.ENVIRONMENT == 'dev' ? DEV_URL : params.ENVIRONMENT == 'staging' ? STAGING_URL : PROD_URL}"
        ENABLE_SCREENSHOT = "${params.ENABLE_SCREENSHOT}"
        ENV_DISPLAY = "${params.ENVIRONMENT == 'dev' ? 'dev-' + params.DEV_NUMBER + '-build-' + env.BUILD_NUMBER : params.ENVIRONMENT == 'staging' ? 'staging-build-' + env.BUILD_NUMBER : 'prod-build-' + env.BUILD_NUMBER}"
    }

    stages {
        stage('Schedule or Manual') {
            steps {
                script {
                    def isScheduled = currentBuild.getBuildCauses('hudson.triggers.TimerTrigger$TimerTriggerCause').size() > 0
                    if (isScheduled) {
                        currentBuild.displayName = "Schedule Run (dev-269, dev-270) (#${env.BUILD_NUMBER})"
                        ['269', '270'].each { devNum ->
                            build job: env.JOB_NAME, parameters: [
                                string(name: 'DEV_NUMBER', value: devNum),
                                string(name: 'INCLUDE_TYPE', value: params.INCLUDE_TYPE),
                                string(name: 'INCLUDE_VALUE', value: params.INCLUDE_VALUE),
                                string(name: 'BRANCH', value: params.BRANCH),
                                string(name: 'ENVIRONMENT', value: params.ENVIRONMENT),
                                string(name: 'ENABLE_SCREENSHOT', value: 'false') // Force to false for scheduled runs
                            ], wait: false
                        }
                        currentBuild.result = 'SUCCESS'
                        return
                    } else {
                        currentBuild.displayName = "dev-${params.DEV_NUMBER}-build-${env.BUILD_NUMBER} (#${env.BUILD_NUMBER})"
                    }
                    echo "Pipeline running for: ${currentBuild.displayName} (Jenkins Build Number: ${env.BUILD_NUMBER})"
                }
            }
        }
        stage('Display Build Info') {
            steps {
                script {
                    def isScheduled = currentBuild.getBuildCauses('hudson.triggers.TimerTrigger$TimerTriggerCause').size() > 0
                    def prefix = isScheduled ? 'schedule-run-' : ''
                    currentBuild.displayName = "${prefix}dev-${params.DEV_NUMBER}-build-${env.BUILD_NUMBER} (#${env.BUILD_NUMBER})"
                    echo "Pipeline running for: ${prefix}dev-${params.DEV_NUMBER}-build-${env.BUILD_NUMBER} (Jenkins Build Number: ${env.BUILD_NUMBER})"
                }
            }
        }
        stage('Checkout') {
            when {
                expression {
                    // Only run if NOT scheduled
                    currentBuild.getBuildCauses('hudson.triggers.TimerTrigger$TimerTriggerCause').size() == 0
                }
            }
            steps {
                git url: 'git@dev-gitlab.convr.in:d3-test/robotframework-browser.git', branch: "${params.BRANCH}"
            }
        }

        stage('Build Docker Image') {
            when {
                expression {
                    // Only run if NOT scheduled
                    currentBuild.getBuildCauses('hudson.triggers.TimerTrigger$TimerTriggerCause').size() == 0
                }
            }
            steps {
                script {
                    docker.build(env.DOCKER_IMAGE, '.')
                }
            }
        }

        stage('Run Tests') {
            when {
                expression {
                    // Only run if NOT scheduled
                    currentBuild.getBuildCauses('hudson.triggers.TimerTrigger$TimerTriggerCause').size() == 0
                }
            }
            steps {
                script {
                    sh "sudo rm -rf results1 || true && mkdir -p results1"
                    def image = docker.image(env.DOCKER_IMAGE)
                    sh """
                        docker run --rm --shm-size=10g \
                        -v ${pwd()}/results1:/robot-tests/results \
                        -e ENV_URL=${env.ENV_URL} \
                        -e ENABLE_SCREENSHOT=${env.ENABLE_SCREENSHOT} \
                        ${env.DOCKER_IMAGE} \
                        ${params.INCLUDE_TYPE} ${params.INCLUDE_VALUE}
                    """
                }
            }
        }
    }

    post {
        always {
            script {
                def isScheduled = currentBuild.getBuildCauses('hudson.triggers.TimerTrigger$TimerTriggerCause').size() > 0
                if (!isScheduled) {
                    // Only run post actions for non-scheduled builds
                    archiveArtifacts artifacts: 'results1/**/*', fingerprint: true

                    robot(
                        outputPath: "results1",
                        passThreshold: 90.0,
                        unstableThreshold: 70.0,
                        disableArchiveOutput: false,
                        outputFileName: "output.xml",
                        logFileName: 'log.html',
                        reportFileName: 'report.html',
                        countSkippedTests: true,
                        otherFiles: 'screenshot-*.png'
                    )
                }
            }
        }

        aborted {
            mail body: 'robotframework-browser jenkins', from: 'noreply@convr.com', subject: 'robotframework-browser-tests: ABORTED', to: 'Prabhakaran.Sundaram-gdt@convr.com'
        }
    }
}
