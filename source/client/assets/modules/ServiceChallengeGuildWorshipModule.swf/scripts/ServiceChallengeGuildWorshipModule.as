package
{
   import flash.display.Sprite;
   import game.mvc.module.IModule;
   import game.mvc.module.IModulePart;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class ServiceChallengeGuildWorshipModule extends Sprite implements IModule, IModulePart
   {
      
      public function ServiceChallengeGuildWorshipModule()
      {
         super();
      }
      
      public function init() : void
      {
      }
      
      public function dispose() : void
      {
      }
      
      public function show(param1:Object) : void
      {
      }
      
      public function close() : void
      {
      }
      
      public function get isLive() : Boolean
      {
         return false;
      }
      
      public function set isLive(param1:Boolean) : void
      {
      }
   }
}

