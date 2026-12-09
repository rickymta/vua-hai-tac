package WorldResSignup.proxy
{
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SignupProxy extends Proxy
   {
      
      public static const NAME:String = "WorldResSignupProxy";
      
      private var _signupInfos:Array = null;
      
      public function SignupProxy()
      {
         super(NAME);
      }
      
      public function get signupInfos() : Array
      {
         return this._signupInfos;
      }
      
      public function set signupInfos(param1:Array) : void
      {
         this._signupInfos = param1;
      }
      
      public function get signupInfoCount() : uint
      {
         return this._signupInfos.length;
      }
   }
}

