package challenge.mvc.view.utils
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.errors.IllegalOperationError;
   import flash.system.ApplicationDomain;
   import flash.utils.getQualifiedClassName;
   
   public class ViewUtilities
   {
      
      public function ViewUtilities()
      {
         super();
      }
      
      public static function cloneInstance(param1:DisplayObject) : DisplayObject
      {
         var _loc2_:Class = getClass(getInstanceClassName(param1)) as Class;
         return new _loc2_() as DisplayObject;
      }
      
      public static function getInstanceClassName(param1:DisplayObject) : String
      {
         return getQualifiedClassName(param1).replace("::",".");
      }
      
      public static function getInstance(param1:String, param2:ApplicationDomain = null) : Sprite
      {
         var _loc3_:Class = getClass(param1,param2);
         return new _loc3_();
      }
      
      public static function getClass(param1:String, param2:ApplicationDomain = null) : Class
      {
         var className:String = param1;
         var domain:ApplicationDomain = param2;
         var classDomain:ApplicationDomain = domain == null ? ApplicationDomain.currentDomain : domain;
         try
         {
            return classDomain.getDefinition(className) as Class;
         }
         catch(e:Error)
         {
            throw new IllegalOperationError(className + " definition not found");
         }
      }
      
      public static function getSpriteBTN(param1:Boolean = true) : Sprite
      {
         var _loc2_:Sprite = new Sprite();
         convertButtonMode(_loc2_,param1);
         return _loc2_;
      }
      
      public static function convertButtonMode(param1:Sprite, param2:Boolean = true) : void
      {
         param1.useHandCursor = param2;
         param1.buttonMode = param2;
         param1.mouseChildren = false;
      }
      
      public static function removeButtonMode(param1:Sprite) : void
      {
         param1.buttonMode = false;
         param1.useHandCursor = false;
         param1.mouseChildren = true;
      }
   }
}

