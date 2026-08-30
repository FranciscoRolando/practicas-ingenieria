// Jenkinsfile de referencia para un proyecto Java/Spring: compilación,
// pruebas, análisis de calidad y empaquetado. Ajústalo al toolbox del
// proyecto (este es el estándar que se aplica en los repositorios del
// portafolio).
pipeline {
    agent any

    tools {
        jdk 'jdk17'
        maven 'maven-3.9'
    }

    options {
        timestamps()
        timeout(time: 20, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    environment {
        // Sin secretos literales: se leen de las credenciales del Jenkins.
        SONAR_TOKEN = credentials('sonar-token')
    }

    stages {
        stage('Compilar') {
            steps {
                sh 'mvn -B clean compile'
            }
        }
        stage('Probar') {
            steps {
                sh 'mvn -B test'
            }
            post {
                always {
                    junit '**/target/surefire-reports/*.xml'
                }
            }
        }
        stage('Calidad') {
            steps {
                sh 'mvn -B sonar:sonar -Dsonar.login=$SONAR_TOKEN'
            }
        }
        stage('Empaquetar') {
            steps {
                sh 'mvn -B -DskipTests package'
            }
        }
        stage('Publicar artefacto') {
            steps {
                // Línea de integración con el repositorio de artefactos del
                // cliente. Se deja como punto de extensión.
                echo "Publicar target/*.jar en el artifact repository"
            }
        }
    }

    post {
        always {
            cleanWs()
        }
        failure {
            slackSend color: 'danger', message: "Fallo el pipeline ${env.JOB_NAME} ${env.BUILD_NUMBER}"
        }
        success {
            slackSend color: 'good', message: "Pipeline exitoso ${env.JOB_NAME} ${env.BUILD_NUMBER}"
        }
    }
}