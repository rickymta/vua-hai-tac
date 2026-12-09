package
{
   import flash.display.Sprite;
   import game.mvc.module.IModule;
   
   [SWF(width="1260",height="660",backgroundColor="#999999",frameRate="30")]
   public class BattleModule extends Sprite implements IModule
   {
      
      private var ver:String = "1.1";
      
      public function BattleModule()
      {
         super();
      }
      
      public function init() : void
      {
      }
      
      public function dispose() : void
      {
      }
   }
}

