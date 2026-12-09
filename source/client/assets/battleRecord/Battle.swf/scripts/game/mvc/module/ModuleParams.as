package game.mvc.module
{
   public class ModuleParams
   {
      
      public static var act_Open:int = 0;
      
      public static var act_Close:int = 1;
      
      public var moduleName:String;
      
      public var action:int = 0;
      
      public var data:Object;
      
      public var isCenter:Boolean;
      
      public var isModel:Boolean;
      
      public function ModuleParams(param1:String, param2:int = 0, param3:Object = null, param4:Boolean = true, param5:Boolean = false)
      {
         super();
         this.moduleName = param1;
         this.action = param2;
         this.data = param3;
         this.isCenter = param4;
         this.isModel = param5;
      }
   }
}

