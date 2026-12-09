package ServiceChallengeGuildWorship.mediator
{
   import ServiceChallengeGuildWorship.command.GuildWorshipCommentCommands;
   import ServiceChallengeGuildWorship.proxy.ServiceChallengeGuildWorshipProxy;
   import ServiceChallengeGuildWorship.view.GuildWorshipComment;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class GuildWorshipCommentMediator extends PirateMediator
   {
      
      public static const NAME:String = "GuildWorshipCommentMediator";
      
      public function GuildWorshipCommentMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().btnOk.addEventListener(MouseEvent.CLICK,this.okClick);
         this.getView().btnCacel.addEventListener(MouseEvent.CLICK,this.cacelClick);
      }
      
      private function cacelClick(param1:MouseEvent) : void
      {
         this.getView().close();
      }
      
      private function okClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.getView().input.text != "")
         {
            _loc2_ = this.getView().input.text;
            sendNotification(NoticeConst.CS_CHALLENGEWORSHIPCHANGELEAVE,[_loc2_,this.getView().id]);
            this.getView().close();
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ChallageGuildMatch.27"),
               "textFormat":TextFormatLib.red_12px
            });
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ServiceChallengeGuildWorshipProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_CHALLENGEWORSHIPCHANGELEAVE,GuildWorshipCommentCommands);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CS_CHALLENGEWORSHIPCHANGELEAVE);
      }
      
      public function getView() : GuildWorshipComment
      {
         return this.viewComponent as GuildWorshipComment;
      }
   }
}

