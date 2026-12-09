package pet.mvc.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetBornCommand;
   import pet.mvc.view.PetFollowWindow;
   import util.Globalization;
   
   public class PetFollowMediator extends PirateMediator
   {
      
      public static const NAME:String = "PetFollowMediator";
      
      public function PetFollowMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.showHandler;
         this.getView().sureBtn.addEventListener(MouseEvent.CLICK,this.suerHandler);
      }
      
      private function suerHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = Boolean(this.getView().petfolBtn.isCheck);
         sendNotification(NoticeConst.CS_PET_FOLLOW,_loc2_);
      }
      
      public function showHandler(param1:Object) : void
      {
         if(MainData.getInstance().petGroupData.is_show_pet)
         {
            this.getView().petfolBtn.isCheck = true;
         }
         else
         {
            this.getView().petNotFolBtn.isCheck = true;
         }
         if(MainData.getInstance().petDeputyData.is_show_copet)
         {
            this.getView().copetfolBtn.isCheck = true;
         }
         else
         {
            this.getView().copetNotFolBtn.isCheck = true;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_FOLLOW,NoticeConst.SC_COPET_FOLLOW];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Boolean = false;
         switch(param1.getName())
         {
            case NoticeConst.SC_PET_FOLLOW:
               _loc2_ = Boolean(this.getView().copetfolBtn.isCheck);
               sendNotification(NoticeConst.CS_COPET_FOLLOW,_loc2_);
               break;
            case NoticeConst.SC_COPET_FOLLOW:
               this.getView().close();
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("copetRoom.21"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
         }
      }
      
      public function getView() : PetFollowWindow
      {
         return this.viewComponent as PetFollowWindow;
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_PET_FOLLOW,PetBornCommand);
         facade.registerCommand(NoticeConst.CS_COPET_FOLLOW,PetBornCommand);
      }
      
      override public function onRemove() : void
      {
      }
   }
}

