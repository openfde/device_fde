# risk-control parity: keep build metadata aligned with retail tangorpro
export BUILD_USERNAME=android-build
export BUILD_HOSTNAME=abfarm-release-01
export BUILD_NUMBER=11700000



function syncFdeApk {
 	configPath=${ANDROID_BUILD_TOP}/device/openfde/fde/fde_systemui/BoringdroidSystemUI
	compareAndDownload  ${configPath}  ${configPath}.apk
	configPath=${ANDROID_BUILD_TOP}/device/openfde/fde/fde_gallery/FdeGallery
	compareAndDownload ${configPath} ${configPath}.apk
}

function compareAndDownload  {
	download_url=`cat ${1} |awk  '{print $1}'`
	md5=`cat ${1} |awk '{print $2}'`
	noNeedDownload=0
	if [  -n "$md5" ];then
		if [ -e ${2} ];then
			currentMd5=`md5sum ${2} |awk  '{print $1}'`
				if [ "$currentMd5" = "$md5" ];then
					noNeedDownload=1
				fi	
		fi
	fi
	if [ $noNeedDownload -eq 0 ];then
		wget ${download_url} -O ${2}
	fi
}	
