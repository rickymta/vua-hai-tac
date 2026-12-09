package ServiceChallengeGuildWorship.mediator
{
   import ServiceChallengeGuildWorship.command.ServiceChallengeGuildWorshipCommand;
   import ServiceChallengeGuildWorship.proxy.ServiceChallengeGuildWorshipProxy;
   import ServiceChallengeGuildWorship.view.GuildWorshipPerson;
   import ServiceChallengeGuildWorship.view.GuildWorshipWindow;
   import game.data.*;
   import game.manager.XmlManager;
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.utils.GeneralUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.time.TimeManager;
   
   public class ServiceChallengeGuildWorshipMediator extends PirateMediator
   {
      
      public static const NAME:String = "ServiceChallengeGuildWorshipMediator";
      
      public function ServiceChallengeGuildWorshipMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHandler = this.show;
      }
      
      public function show() : void
      {
         var _loc1_:int = this.currentViewId();
         this.getView().setPkNum(_loc1_);
         sendNotification(NoticeConst.CS_CHALLENGEWORSHIPGETINFO);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new ServiceChallengeGuildWorshipProxy());
         AppFacade.instance.registerMultiCommand(ServiceChallengeGuildWorshipCommand,NoticeConst.CS_CHALLENGEWORSHIPGETINFO);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_CHALLENGEWORSHIPGETINFO);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CHALLENGEWORSHIPCHANGELEAVE,NoticeConst.SC_CHALLENGEWORSHIPGETINFO,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:ActivityGuildProxy = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_CHALLENGEWORSHIPCHANGELEAVE:
               _loc2_ = param1.getBody() as Array;
               GuildWorshipPerson(this.getView().personItem).setLeaveInfo(_loc2_[0]);
               break;
            case NoticeConst.SC_CHALLENGEWORSHIPGETINFO:
               _loc3_ = AppFacade.instance.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
               _loc4_ = param1.getBody() as Array;
               _loc5_ = MainData.getInstance().userData.all_servers;
               GuildWorshipPerson(this.getView().personItem).setData(_loc4_[0],0);
               if(_loc4_[0])
               {
                  if(_loc5_.indexOf(_loc4_[0].server_id) != -1 && _loc4_[0].guild_id == MainData.getInstance().guildData.guild_id && Boolean(_loc3_.isPresent))
                  {
                     this.getView().worshipBtn.visible = false;
                     GuildWorshipPerson(this.getView().personItem).changeBtn.visible = true;
                  }
                  else
                  {
                     this.getView().worshipBtn.visible = true;
                     GuildWorshipPerson(this.getView().personItem).changeBtn.visible = false;
                  }
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this.getView().stageResize();
         }
      }
      
      private function currentViewId() : int
      {
         var xml:XML = null;
         var id:int = 0;
         var arr:XMLList = null;
         xml = XmlManager.getXml("guildConquest").children().(@id == MainData.getInstance().guildChallengeData.id)[0];
         id = this.judgeInTimeById(MainData.getInstance().guildChallengeData.id,false) ? int(MainData.getInstance().guildChallengeData.id - 1) : int(MainData.getInstance().guildChallengeData.id);
         arr = XmlManager.getXml("guildConquest").children().(@id == id);
         if(Boolean(arr) && arr.length() > 0)
         {
            return arr[0].@viewId;
         }
         return 0;
      }
      
      private function judgeInTimeById(param1:int, param2:Boolean = true) : Boolean
      {
         var xml:XML = null;
         var now:Number = NaN;
         var min:Number = NaN;
         var max:Number = NaN;
         var id:int = param1;
         var judgeBegin:Boolean = param2;
         xml = XmlManager.getXml("guildConquest").children().(@id == id)[0];
         now = Number(TimeManager.getInstance().getTime());
         min = Number(GeneralUtil.parseDate(xml.@signTime.toString().split(",").shift().split("|")[0]).getTime());
         max = Number(GeneralUtil.parseDate(xml.@promoted_time.toString().split(",").pop().split("|")[1]).getTime());
         return now < max && (!judgeBegin || now > min);
      }
      
      public function getView() : GuildWorshipWindow
      {
         return this.viewComponent as GuildWorshipWindow;
      }
   }
}

