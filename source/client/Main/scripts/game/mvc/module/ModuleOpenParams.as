package game.mvc.module
{
   public class ModuleOpenParams
   {
      
      public var moduleName:String;
      
      public var isWindow:Boolean;
      
      public function ModuleOpenParams(param1:String, param2:Boolean)
      {
         super();
         this.moduleName = param1;
         this.isWindow = param2;
      }
   }
}

