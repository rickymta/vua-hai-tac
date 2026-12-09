package game.modules.town.commands
{
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.user.PlaceType;
   import game.manager.GlobalDataManager;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskTools;
   import game.modules.town.MapId;
   import game.modules.town.TownUtil;
   import game.modules.town.proxys.TownMapProxy;
   import game.modules.worldboss.data.BossInfo;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.Activity;
   import game.xmlParsers.activity.ActivityManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class TownMapCommand extends SimpleCommand
   {
      
      public function TownMapCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var townId:int = 0;
         var data:Object = null;
         var bossId:int = 0;
         var acdata:Activity = null;
         var bossId2:int = 0;
         var notification:INotification = param1;
         var proxy:TownMapProxy = this.facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
         switch(notification.getName())
         {
            case NoticeConst.ENTER_TOWN:
               townId = int(notification.getBody());
               if(!townId)
               {
                  townId = MainData.getInstance().userData.last_town_id;
               }
               this.gEnterTown(townId);
               break;
            case NoticeConst.ENTER_CLUB:
               if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step22))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.86")});
                  return;
               }
               if(TaskTools.isHangUp())
               {
                  return;
               }
               proxy.checkClub();
               break;
            case NoticeConst.ENTER_CLUBNOW:
               GameScene.loadSceneAndLeaveCheck(GameScene.CLUB,function():void
               {
                  enterClub();
               });
               break;
            case NoticeConst.TOWN_UPDATEPOS:
               data = notification.getBody();
               switch(data.mapid)
               {
                  case MapId.clubMapId:
                  case MapId.hilarityMapId:
                     break;
                  default:
                     if(!MapId.isBossMap(data.mapid))
                     {
                        GlobalDataManager.instance.heroInfo.mapid = data.mapid;
                        GlobalDataManager.instance.heroInfo.tx = data.tx;
                        GlobalDataManager.instance.heroInfo.ty = data.ty;
                     }
               }
               break;
            case NoticeConst.ENTER_WORLDBOSS:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               bossId = int(notification.getBody());
               if(!bossId)
               {
                  bossId = GlobalDataManager.instance.heroInfo.posId;
               }
               acdata = ActivityManager.getActivityByID(BossInfo.getBossXml(bossId).@activityId);
               if(!acdata.isActive())
               {
                  if(GameScene.layer1SceneId == -1)
                  {
                     sendNotification(NoticeConst.ENTER_TOWN);
                  }
                  return;
               }
               MapId.isAutoAttackBoss = false;
               sendNotification(NoticeConst.CS_BOSS_CANENTER,bossId);
               break;
            case NoticeConst.ENTER_WORLDBOSS_NOW:
               bossId2 = int(notification.getBody());
               GameScene.loadScene(GameScene.WORLDBOSS,function():void
               {
                  GameScene.leaveSceneCheck(enterWorldBoss,bossId2);
               });
               break;
            case NoticeConst.RETURN_GAMESCENE:
               switch(GlobalDataManager.instance.heroInfo.posState)
               {
                  case PlaceType.club:
                     sendNotification(NoticeConst.ENTER_CLUB);
                     break;
                  case PlaceType.town:
                     sendNotification(NoticeConst.ENTER_TOWN);
                     break;
                  case PlaceType.worldBoss:
                     sendNotification(NoticeConst.ENTER_WORLDBOSS);
                     break;
                  case PlaceType.townTeamBoss:
               }
               break;
            case NoticeConst.CS_TOWN_HIDE:
               TownMapProxy(this.facade.retrieveProxy(TownMapProxy.NAME)).townHide(Boolean(notification.getBody()));
               break;
            case NoticeConst.CS_USER_GETSETTINGS:
               proxy.getSettings();
               break;
            case NoticeConst.CS_USER_SETVISIBLECOUNT:
               proxy.setVisibleCount(int(notification.getBody()));
               break;
            case NoticeConst.TOWN_TEAM_FIGHT_CARD_TURN_CLOSE:
               proxy.closeTownTeamFight();
               break;
            case NoticeConst.CHECK_ENTER_PIRATE_ARENA:
               GameScene.loadSceneAndLeaveCheck(GameScene.PIRATE_ARENA_BATTLE,function():void
               {
                  enterPirateArena();
               });
         }
      }
      
      private function gEnterTown(param1:int) : void
      {
         var xmlList:XMLList = null;
         var sceneId:int = 0;
         var townid:int = param1;
         xmlList = XmlManager.abyss_room.abyss_room.(@townId == townid);
         sceneId = Boolean(xmlList) && Boolean(xmlList.length()) ? GameScene.TOWN_FOR_TEAM : GameScene.TOWN;
         GameScene.loadSceneAndLeaveCheck(sceneId,function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.LOADING_START);
            AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[MapId.loadingTips,0]);
            var _loc1_:TownMapProxy = facade.retrieveProxy(TownMapProxy.NAME) as TownMapProxy;
            GlobalDataManager.instance.heroInfo.posState = PlaceType.town;
            _loc1_.checkEnterMap(townid);
         });
      }
      
      private function enterWorldBoss(param1:Object, param2:Object = null) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LOADING_START);
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[MapId.loadingTips,0]);
         var _loc3_:int = int(param1);
         var _loc4_:int = _loc3_;
         var _loc5_:Point = TownUtil.getLoginPos(_loc4_);
         GlobalDataManager.instance.heroInfo.posState = PlaceType.worldBoss;
         GameScene.switchToScene(GameScene.WORLDBOSS,{
            "townId":_loc4_,
            "tx":_loc5_.x,
            "ty":_loc5_.y
         });
      }
      
      private function enterClub() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LOADING_START);
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[MapId.loadingTips,0]);
         var _loc1_:Point = TownUtil.getLoginPos(MapId.clubMapId);
         GlobalDataManager.instance.heroInfo.posState = PlaceType.club;
         GameScene.switchToScene(GameScene.CLUB,{
            "townId":MapId.clubMapId,
            "tx":_loc1_.x,
            "ty":_loc1_.y
         });
      }
      
      private function enterPirateArena() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.LOADING_START);
         AppFacade.instance.sendNotification(NoticeConst.LOADING_CONTEXT,[MapId.loadingTips,0]);
         var _loc1_:Point = TownUtil.getLoginPos(MapId.pirateArenaMapId);
         GlobalDataManager.instance.heroInfo.posState = PlaceType.PIRATE_ARENA;
         GameScene.switchToScene(GameScene.PIRATE_ARENA_BATTLE,{
            "townId":MapId.pirateArenaMapId,
            "tx":_loc1_.x,
            "ty":_loc1_.y
         });
         sendNotification(NoticeConst.CS_PIRATE_ARENA_STATE,true);
      }
   }
}

