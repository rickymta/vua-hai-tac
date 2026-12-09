package union.mediators
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.Environment;
   import game.data.MainData;
   import game.modules.union.commands.ContirbuteCommand;
   import game.modules.union.commands.GetContributeListCommand;
   import game.modules.union.commands.GuildInfoCommand;
   import game.modules.union.proxys.GuildInfoProxy;
   import game.modules.union.proxys.GuildScience;
   import game.modules.union.proxys.MemberInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import union.view.ContributeInfoManager;
   import union.view.DevelopSciencePanel;
   import union.view.GuildSciencePanel;
   import util.Globalization;
   
   public class GuildScienceMediator extends Mediator
   {
      
      public static const NAME:String = "guildScience.mvc.view.GuildScienceMediator";
      
      public function GuildScienceMediator(param1:Object = null)
      {
         super(NAME,param1);
         GuildSciencePanel(param1).addEventListener(GuildSciencePanel.DEV_SCIENCE,this.devScienceHandler);
         GuildSciencePanel(param1).addEventListener(GuildSciencePanel.UP_BANQUET,this.upBanquetHandler);
         GuildSciencePanel(param1).addEventListener(GuildSciencePanel.SETDEFAULT_TECH,this.seDefaultTechHandler);
      }
      
      private function seDefaultTechHandler(param1:DataEvent) : void
      {
         var _loc2_:GuildInfoProxy = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
         if(_loc2_.getDefaultScience() == int(param1.data))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("science.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_GUILD_SET_DEFAULT_TECH,int(param1.data));
      }
      
      private function upBanquetHandler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_GUILD_UPGRADEHBANQUET);
      }
      
      private function devScienceHandler(param1:Event) : void
      {
         var _loc2_:DevelopSciencePanel = new DevelopSciencePanel();
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc4_:MemberInfoProxy = MemberInfoProxy(facade.retrieveProxy(MemberInfoProxy.NAME));
         var _loc5_:GuildInfoProxy = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
         var _loc6_:int = int.MAX_VALUE;
         var _loc7_:GuildScience = _loc5_.getScienceValueByID(GuildInfoProxy.SCIENCE_GUILDLEVEL);
         if(_loc5_.getDefaultScience() == GuildInfoProxy.SCIENCE_GUILDLEVEL)
         {
            if(_loc7_.level + 1 == Environment.GUILD_MAX_LEVEL)
            {
               _loc6_ = _loc7_.maxValue - _loc7_.value;
            }
         }
         else if(_loc7_.level == Environment.GUILD_MAX_LEVEL)
         {
            _loc7_ = _loc5_.getScienceValueByID(_loc5_.getDefaultScience());
            if(_loc7_.level + 1 == Environment.GUILD_MAX_LEVEL)
            {
               _loc6_ = _loc7_.maxValue - _loc7_.value;
            }
         }
         _loc2_.setData(_loc3_ * Environment.MEMBER_GUILD_DAY_DEVELOP_BASEVALUE,_loc4_.day_belly_num,_loc5_.getScienceValueByID(_loc5_.getDefaultScience()),_loc6_);
         PopUpCenter.addPopUp(DevelopSciencePanel.NAME,_loc2_,true,true);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GUILD_GET_CONTRIBUTEMEMBERLIST,GetContributeListCommand);
         facade.registerCommand(NoticeConst.CS_GUILD_GETGUILDINFO,GuildInfoCommand);
         AppFacade.instance.registerMultiCommand(ContirbuteCommand,NoticeConst.CS_GUILD_UPGRADEHBANQUET,NoticeConst.CS_GUILDSCIENCE_DEVELOP,NoticeConst.CS_GUILD_SET_DEFAULT_TECH);
         facade.registerProxy(new MemberInfoProxy());
         facade.registerProxy(new GuildInfoProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GUILD_GET_CONTRIBUTEMEMBERLIST);
         facade.removeCommand(NoticeConst.CS_GUILD_GETGUILDINFO);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_GUILD_UPGRADEHBANQUET,NoticeConst.CS_GUILDSCIENCE_DEVELOP,NoticeConst.CS_GUILD_SET_DEFAULT_TECH);
         facade.removeProxy(MemberInfoProxy.NAME);
         facade.removeProxy(GuildInfoProxy.NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GUILD_GET_CONTRIBUTEMEMBERLIST,NoticeConst.SC_GUILD_GETMEMEBER,NoticeConst.SET_UNIONINFO,NoticeConst.SC_GUILD_GETGUILDINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:GuildInfoProxy = null;
         var _loc4_:MemberInfoProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_GUILD_GET_CONTRIBUTEMEMBERLIST:
               GuildSciencePanel(viewComponent).setGuildContributeInfo(ContributeInfoManager.parseData(param1.getBody() as Array));
               break;
            case NoticeConst.SC_GUILD_GETMEMEBER:
               sendNotification(NoticeConst.CS_GUILD_GET_CONTRIBUTEMEMBERLIST);
               break;
            case NoticeConst.SC_GUILD_GETGUILDINFO:
               _loc2_ = int(param1.getBody());
            case NoticeConst.SET_UNIONINFO:
               _loc3_ = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
               _loc4_ = MemberInfoProxy(facade.retrieveProxy(MemberInfoProxy.NAME));
               GuildSciencePanel(viewComponent).setGuildInfo(_loc2_ || int(_loc3_.getDefaultScience()),_loc3_.getAllScience(),_loc3_.getRewardPoint(),_loc4_.isNone);
         }
      }
   }
}

