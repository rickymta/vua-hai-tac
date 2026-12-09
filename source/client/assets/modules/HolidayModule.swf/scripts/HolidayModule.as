package
{
   import flash.display.Sprite;
   import game.mvc.module.IModule;
   
   [SWF(width="1000",height="500",backgroundColor="#ffffff",frameRate="30")]
   public class HolidayModule extends Sprite implements IModule
   {
      
      public function HolidayModule()
      {
         super();
      }
      
      public function dispose() : void
      {
      }
      
      public function init() : void
      {
      }
   }
}

