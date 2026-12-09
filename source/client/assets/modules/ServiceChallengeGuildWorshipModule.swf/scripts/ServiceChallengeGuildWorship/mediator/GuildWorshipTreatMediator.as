package ServiceChallengeGuildWorship.mediator
{
   import ServiceChallengeGuildWorship.command.GuildWorshipTreatCommand;
   import ServiceChallengeGuildWorship.proxy.ServiceChallengeGuildWorshipProxy;
   import ServiceChallengeGuildWorship.view.GuildWorshipTreat;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GuildWorshipTreatMediator extends PirateMediator
   {
      
      public static const NAME:String = "GuildWorshipTreatMediator";
      
      private var data:Array = [];
      
      public function GuildWorshipTreatMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().list.addItems([{"type":4},{"type":5},{"type":6}]);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_CHALLENGEWORSHIPADDFEEL);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CHALLENGEWORSHIPADDFEEL];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         switch(param1.getName())
         {
            case NoticeConst.SC_CHALLENGEWORSHIPADDFEEL:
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
         facade.registerProxy(new ServiceChallengeGuildWorshipProxy());
         AppFacade.instance.registerMultiCommand(GuildWorshipTreatCommand,NoticeConst.CS_CHALLENGEWORSHIPADDFEEL,NoticeConst.CS_CHALLENGEWORSHIPGUESTS);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_CHALLENGEWORSHIPADDFEEL,NoticeConst.CS_CHALLENGEWORSHIPGUESTS);
      }
      
      public function getView() : GuildWorshipTreat
      {
         return this.viewComponent as GuildWorshipTreat;
      }
   }
}

