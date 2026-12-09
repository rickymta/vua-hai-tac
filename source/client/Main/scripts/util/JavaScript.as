package util
{
   import flash.external.ExternalInterface;
   
   public final class JavaScript
   {
      
      private static var _addCookieXML:XML = <script>
				<![CDATA[
					function addCookie(objName,objValue,objHours){//添加cookie
						var str = objName + "=" + escape(objValue);
						if(objHours > 0){//为0时不设定过期时间，浏览器关闭时cookie自动消失
							var date = new Date();
							var ms = objHours* 3600* 1000;
							date.setTime(date.getTime() + ms);
							str += "; expires=" + date.toGMTString();
						}
						document.cookie = str;
//						alert("添加cookie成功");
					}
				]]>
			</script>;
      
      private static var _getCookieXML:XML = <script>
				<![CDATA[
					function getCookie(objName){//获取指定名称的cookie的值
						var sid = request("sid");
						if(sid!=''){
							return sid;
						}
						var arrStr = document.cookie.split("; ");
						for(var i = 0;i < arrStr.length;i ++){
							var temp = arrStr[i].split("=");
							if(temp[0] == objName) return unescape(temp[1]);
						}
			
						function request(paras){
							var url = location.href;
							var paraString = url.substring(url.indexOf("?")+1,url.length).split("&");
							var paraObj = {}
							for (i=0; j=paraString[i]; i++){
								paraObj[j.substring(0,j.indexOf("=")).toLowerCase()] = j.substring(j.indexOf("=")+1,j.length);
							}
							var returnValue = paraObj[ paras.toLowerCase() ];
							if(typeof(returnValue)=="undefined"){
								return "";
							}else{
								return returnValue;
							}
						}
					}
					
				]]>
			</script>;
      
      public function JavaScript()
      {
         super();
      }
      
      public static function addCookie(param1:String, param2:String, param3:uint = 0) : void
      {
         ExternalInterface.call(_addCookieXML,param1,param2,param3);
      }
      
      public static function getCookie(param1:String) : String
      {
         return ExternalInterface.call(_getCookieXML,param1);
      }
      
      public static function alert(param1:String) : void
      {
         ExternalInterface.call("alert",param1);
      }
   }
}

