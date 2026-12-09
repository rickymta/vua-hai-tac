package
{
   import chat.mvc.mediator.ChatHornMediator;
   import game.modules.chat.command.GetHeroInfoCommand;
   import game.modules.chat.proxy.GetHeroInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class ChatModule extends UISprite implements IModule
   {
      
      public function ChatModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_GETHEROINFO,GetHeroInfoCommand);
         AppFacade.instance.registerProxy(new GetHeroInfoProxy());
         this.registerHorn();
      }
      
      private function registerHorn() : void
      {
         AppFacade.instance.registerMediator(new ChatHornMediator(null));
      }
   }
}

