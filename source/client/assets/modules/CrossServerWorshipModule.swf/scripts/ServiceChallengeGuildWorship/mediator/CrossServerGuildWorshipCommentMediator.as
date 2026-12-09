package ServiceChallengeGuildWorship.mediator
{
   import ServiceChallengeGuildWorship.command.CrossGuildWorshipCommentCommands;
   import ServiceChallengeGuildWorship.proxy.CrossServiceChallengeGuildWorshipProxy;
   import ServiceChallengeGuildWorship.view.CrossGuildWorshipComment;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import util.Globalization;
   
   public class CrossServerGuildWorshipCommentMediator extends PirateMediator
   {
      
      public static const NAME:String = "CrossServerGuildWorshipCommentMediator";
      
      public function CrossServerGuildWorshipCommentMediator(param1:Object = null)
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
            sendNotification(NoticeConst.CS_CROSSTEAM_WORSHIPCHANGELEAVE,[_loc2_,this.getView().id]);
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
         facade.registerProxy(new CrossServiceChallengeGuildWorshipProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_CROSSTEAM_WORSHIPCHANGELEAVE,CrossGuildWorshipCommentCommands);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CS_CROSSTEAM_WORSHIPCHANGELEAVE);
      }
      
      public function getView() : CrossGuildWorshipComment
      {
         return this.viewComponent as CrossGuildWorshipComment;
      }
   }
}

