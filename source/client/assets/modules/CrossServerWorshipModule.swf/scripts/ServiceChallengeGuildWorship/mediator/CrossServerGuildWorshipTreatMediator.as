package ServiceChallengeGuildWorship.mediator
{
   import ServiceChallengeGuildWorship.command.CrossGuildWorshipTreatCommand;
   import ServiceChallengeGuildWorship.proxy.CrossServiceChallengeGuildWorshipProxy;
   import ServiceChallengeGuildWorship.view.CrossGuildWorshipTreat;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CrossServerGuildWorshipTreatMediator extends PirateMediator
   {
      
      public static const NAME:String = "CrossServerGuildWorshipTreatMediator";
      
      private var data:Array = [];
      
      public function CrossServerGuildWorshipTreatMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().list.addItems([{"type":1},{"type":2},{"type":3}]);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_CROSSTEAM_WORSHIPADDFEEL);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CROSSTEAM_WORSHIPADDFEEL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         switch(param1.getName())
         {
            case NoticeConst.SC_CROSSTEAM_WORSHIPADDFEEL:
               this.data.length = 0;
               _loc2_ = [];
               for each(_loc3_ in param1.getBody())
               {
                  _loc2_.push(_loc3_);
               }
               _loc2_.length = 8;
               for each(_loc4_ in _loc2_)
               {
                  this.data.unshift({
                     "type":_loc4_.worship_type,
                     "name":_loc4_.uname,
                     "uid":_loc4_.uid,
                     "lv":_loc4_.lv
                  });
               }
               this.getView().topList.clearAll();
               this.getView().topList.addItems(this.data);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new CrossServiceChallengeGuildWorshipProxy());
         AppFacade.instance.registerMultiCommand(CrossGuildWorshipTreatCommand,NoticeConst.CS_CROSSTEAM_WORSHIPADDFEEL,NoticeConst.CS_CROSSTEAM_WORSHIPGUESTS);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_CROSSTEAM_WORSHIPADDFEEL,NoticeConst.CS_CROSSTEAM_WORSHIPGUESTS);
      }
      
      public function getView() : CrossGuildWorshipTreat
      {
         return this.viewComponent as CrossGuildWorshipTreat;
      }
   }
}

