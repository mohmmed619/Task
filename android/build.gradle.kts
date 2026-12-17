allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}
subprojects {
    val pluginProject = project
    pluginManager.withPlugin("com.android.library") {
        if (pluginProject.name == "flutter_jailbreak_detection") {
            pluginProject.extensions.configure<com.android.build.api.dsl.LibraryExtension> {
                namespace = "appmire.be.flutterjailbreakdetection"
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
