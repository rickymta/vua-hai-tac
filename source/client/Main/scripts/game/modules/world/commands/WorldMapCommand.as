package game.modules.world.commands
{
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.modules.task.model.TaskTools;
   import game.modules.world.proxys.WorldProxy;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class WorldMapCommand extends SimpleCommand
   {
      
      public function WorldMapCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var proxy:WorldProxy = null;
         var data:Object = null;
         var notification:INotification = param1;
         proxy = this.facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         data = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.ENTER_WORLDRES:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               GameScene.loadSceneAndLeaveCheck(GameScene.RESAREA,function():void
               {
                  enterWorldRes(notification.getBody());
               });
               break;
            case NoticeConst.ENTER_SEAPORT:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               GameScene.loadSceneAndLeaveCheck(GameScene.PORT,function():void
               {
                  enterSeaPort(notification.getBody());
               });
               break;
            case NoticeConst.ENTER_SEAPORTFORSELF:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               GameScene.loadSceneAndLeaveCheck(GameScene.PORT,function():void
               {
                  enterSeaPortForSelf(notification.getBody());
               });
               break;
            case NoticeConst.ENTER_WORLDMAP:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               GameScene.loadSceneAndLeaveCheck(GameScene.WORLDMAP,function():void
               {
                  enterWorldMap(notification.getBody());
               });
               break;
            case NoticeConst.ENTER_WORLDRES_SELF:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               proxy.goMyRes();
               break;
            case NoticeConst.ENTER_PORT_SELF:
               if(TaskTools.isHangUp())
               {
                  return;
               }
               proxy.goMyPort();
               break;
            case NoticeConst.CS_PORT_RESOURCELIST:
               proxy.getResourceInfoList(data[0],data[1]);
               break;
            case NoticeConst.CS_PORT_SHIPLIST:
               proxy.getShipList(data[0],data[1]);
               break;
            case NoticeConst.CS_PORT_SHIPLISTFORME:
               proxy.getShipListForMe();
               break;
            case NoticeConst.CS_PORT_MOVEINPORT:
               proxy.moveInPort(int(data));
               break;
            case NoticeConst.CS_CITY_MOVEINTOWN:
               if(int(data) == 2)
               {
                  proxy.moveInTown(int(data));
               }
               else
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("qianruconfirm"),XmlManager.townConf[int(data)].@townName),function():void
                  {
                     proxy.moveInTown(int(data));
                  },null,0,true);
               }
               break;
            case NoticeConst.CS_PORT_LOOKSHIP:
               proxy.getSlaveInfo(int(data));
               break;
            case NoticeConst.CS_ATTACKPORT_OCCUPY:
               proxy.attackBoat(int(data));
               break;
            case NoticeConst.CS_USER_UPDATEMSG:
               proxy.updateMsg(data.toString());
               break;
            case NoticeConst.CS_PORT_LOOKKITCHENINFO:
               proxy.getUserKitchenInfo(int(data));
               break;
            case NoticeConst.CS_PORT_LOOKORDERIFNO:
               proxy.getUserOrderInfo(int(data));
               break;
            case NoticeConst.CS_PORT_CLEARORDERCD:
               proxy.clearCDByGold();
               break;
            case NoticeConst.CS_PORT_PLACEORDER:
               proxy.placeOrder(data[0],data[1]);
               break;
            case NoticeConst.CS_MAP_MAPINFO:
               proxy.getMapInfo();
               break;
            case NoticeConst.CS_PORT_RESGIVEUP:
               proxy.giveUpRes(int(data));
               break;
            case NoticeConst.CS_PORT_RESSIGNUP:
               proxy.signUpRes(int(data));
               break;
            case NoticeConst.CS_WORLD_SETGROUP:
               proxy.setGroup(data[0],data[1]);
               break;
            case NoticeConst.CS_WORLD_GETENEMIESDEFATNUM:
               proxy.getEnemiesDefeatNum(data as Array);
               break;
            case NoticeConst.CS_PORT_GETCURPORT:
               proxy.getCurPort();
               break;
            case NoticeConst.CS_PORT_ATTACK:
               proxy.attack(int(data));
               break;
            case NoticeConst.CS_PORT_ATTACKRESOURCE:
               proxy.attackResource(data[0],data[1],data[2],data[3]);
               break;
            case NoticeConst.CS_PORT_SELFRESOURCEINFO:
               proxy.selfRes();
               break;
            case NoticeConst.CS_PORT_GIVENUPRESOURCE:
               proxy.freePortRes(data[0],data[1],data[2]);
               break;
            case NoticeConst.CS_PORT_EXCAVATERESOURCE:
               proxy.excavateResource(data[0],data[1],data[2]);
               break;
            case NoticeConst.CS_PORT_PLUNDERRESOURCE:
               proxy.plunderResource(data[0],data[1],data[2]);
               break;
            case NoticeConst.CS_PORT_GETPLUNDERINFO:
               proxy.getPlunderInfo();
               break;
            case NoticeConst.CS_PORT_RESETPLUNDERCDBYGOLD:
               this.clearPLUNDERCD();
         }
      }
      
      private function clearPLUNDERCD() : void
      {
         var msg:String;
         var gold:int = 0;
         var _confirmCallback:Function = null;
         _confirmCallback = function():void
         {
            if(MainData.getInstance().userData.gold_num < gold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Gl.126"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            var _loc1_:WorldProxy = facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
            _loc1_.resetPlunderCdByGold();
         };
         gold = int(XmlManager.taojinXml.elements()[0].@PlunderCdGold);
         var time:int = WordMapUtil.plunder_cd - TimeManager.getInstance().getTime() / 1000;
         if(time <= 0)
         {
            return;
         }
         gold = Math.ceil(time / gold);
         msg = StringUtil.substitute(Globalization.getString("Globalization.93"),gold);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Resource_RobCD))
         {
            _confirmCallback();
         }
         else
         {
            PopUpCenter.confirmWin(msg,_confirmCallback,null,0,true);
         }
      }
      
      private function enterWorldMap(param1:Object) : void
      {
         var _loc2_:WorldProxy = this.facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         GameScene.switchToScene(GameScene.WORLDMAP,param1);
      }
      
      private function enterWorldRes(param1:Object) : void
      {
         var _loc2_:WorldProxy = this.facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         _loc2_.enterRes(int(param1));
      }
      
      private function enterSeaPortForSelf(param1:Object) : void
      {
         var _loc2_:WorldProxy = this.facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         _loc2_.enterPort(int(param1),true);
      }
      
      private function enterSeaPort(param1:Object, param2:Object = null) : void
      {
         var _loc3_:WorldProxy = this.facade.retrieveProxy(WorldProxy.NAME) as WorldProxy;
         _loc3_.enterPort(int(param1),false);
      }
   }
}

