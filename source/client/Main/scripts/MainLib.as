package
{
   import flash.display.DisplayObject;
   import flash.display.LoaderInfo;
   import flash.display.Sprite;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class MainLib extends Sprite
   {
      
      private static var obj:Object = ReleaseMain;
      
      public function MainLib()
      {
         super();
         if(obj)
         {
            obj = null;
            return;
         }
         throw new Error("");
      }
      
      override public function get root() : DisplayObject
      {
         return null;
      }
      
      override public function get loaderInfo() : LoaderInfo
      {
         return null;
      }
   }
}

