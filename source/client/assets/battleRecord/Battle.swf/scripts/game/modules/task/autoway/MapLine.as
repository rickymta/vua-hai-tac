package game.modules.task.autoway
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.*;
   import game.modules.task.enum.AutoType;
   import game.modules.town.*;
   import game.modules.town.enums.*;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import util.Globalization;
   
   public class MapLine
   {
      
      private static var _instance:MapLine;
      
      public static const SHOP:int = 0;
      
      public static const EXPLORE:int = 1;
      
      private var _targetData:Object;
      
      private var wMapPath:Array = [1,2,3];
      
      private var worldData:Array = ["3_2","4_2","5_1"];
      
      private var _isRun:Boolean;
      
      private var _walkPath:Array = [];
      
      private var _dic:Dictionary;
      
      public function MapLine()
      {
         super();
         this._dic = new Dictionary();
      }
      
      public static function get instance() : MapLine
      {
         if(!_instance)
         {
            _instance = new MapLine();
         }
         return _instance;
      }
      
      public function set targetData(param1:Object) : void
      {
         this._targetData = param1;
      }
      
      public function set isRun(param1:Boolean) : void
      {
         this._isRun = param1;
      }
      
      public function get isRun() : Boolean
      {
         return this._isRun;
      }
      
      public function getGoCopyData() : Object
      {
         var _loc1_:Object = this._targetData;
         if(!_loc1_ || _loc1_.type != AutoType.findCopy)
         {
            return null;
         }
         return _loc1_;
      }
      
      public function searchPathForWorldMap(param1:int, param2:int) : Array
      {
         var _loc3_:Array = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc4_:int = param1;
         var _loc5_:int = param2;
         var _loc6_:int = this.wMapPath.indexOf(param1);
         var _loc7_:int = this.wMapPath.indexOf(param2);
         if(_loc6_ == -1)
         {
            for each(_loc8_ in this.worldData)
            {
               _loc9_ = _loc8_.split("_");
               if(_loc9_[0] == param1)
               {
                  param1 = int(_loc9_[1]);
                  break;
               }
            }
         }
         if(_loc4_ != param1)
         {
            _loc6_ = this.wMapPath.indexOf(param1);
         }
         if(_loc7_ == -1)
         {
            for each(_loc10_ in this.worldData)
            {
               _loc11_ = _loc10_.split("_");
               if(_loc11_[0] == param2)
               {
                  param2 = int(_loc11_[1]);
                  break;
               }
            }
         }
         if(_loc5_ != param2)
         {
            _loc7_ = this.wMapPath.indexOf(param2);
         }
         if(_loc7_ == -1 || _loc6_ == -1)
         {
            return null;
         }
         if(_loc6_ < _loc7_)
         {
            _loc3_ = this.wMapPath.slice(_loc6_,_loc7_ + 1);
         }
         else
         {
            _loc3_ = this.wMapPath.slice(_loc7_,_loc6_ + 1).reverse();
         }
         if(_loc3_[0] != _loc4_)
         {
            _loc3_.unshift(_loc4_);
         }
         if(_loc3_[_loc3_.length - 1] != _loc5_)
         {
            _loc3_.push(_loc5_);
         }
         return _loc3_;
      }
      
      private function parsePath(param1:Array) : void
      {
         var sWorldMapid:int;
         var i:int;
         var dWorldMapid:int = 0;
         var xml:XML = null;
         var wNode:WorldNode = null;
         var worldPaths:Array = param1;
         this._walkPath = [];
         sWorldMapid = worldPaths.shift();
         i = 0;
         while(i < worldPaths.length)
         {
            dWorldMapid = int(worldPaths[0]);
            xml = XmlManager.exitConf.elements().(@tomapid == dWorldMapid && @mapid == sWorldMapid)[0];
            wNode = new WorldNode();
            wNode.exitid = xml.@id;
            this._walkPath.push(wNode);
            sWorldMapid = dWorldMapid;
            i++;
         }
      }
      
      public function findNpcByType(param1:int) : void
      {
         var okFun:Function = null;
         var typeID:int = param1;
         okFun = function():void
         {
            confirmGotoNPC(typeID);
         };
         if(GameScene.getCurrentScene() != GameScene.TOWN)
         {
            PopUpCenter.confirmWin(Globalization.getString("ui.30"),okFun,null,0,true);
         }
         else
         {
            this.confirmGotoNPC(typeID);
         }
      }
      
      private function confirmGotoNPC(param1:int) : void
      {
         var npcID1:int = 0;
         var npcID2:int = 0;
         var typeID:int = param1;
         var townNpc:XML = XmlManager.getXml("townnpc");
         var mapid:int = int(WordMapUtil.getTownForPort(MainData.getInstance().userData.curSeaPort).@townId);
         switch(typeID)
         {
            case EXPLORE:
               npcID1 = int(townNpc.children().(@townID == GlobalDataManager.instance.heroInfo.mapid).@exploreID);
               npcID2 = int(townNpc.children().(@townID == mapid).@exploreID);
               break;
            case SHOP:
               npcID1 = int(townNpc.children().(@townID == GlobalDataManager.instance.heroInfo.mapid).@shopID);
               npcID2 = int(townNpc.children().(@townID == mapid).@shopID);
         }
         if(npcID1 == 0)
         {
            if(MainData.getInstance().userData.curSeaPort == 2)
            {
               return;
            }
            MapLine.instance.findNpc(npcID2);
         }
         else
         {
            MapLine.instance.findNpc(npcID1);
         }
      }
      
      public function findNpc(param1:int) : void
      {
         var npcxml:XML;
         var mapId:int;
         var wFromMapid:int = 0;
         var wToMapid:int = 0;
         var wPaths:Array = null;
         var xml:XML = null;
         var npcId:int = param1;
         GameScene.closeScene(GameScene.layer3SceneId);
         GameScene.closeScene(GameScene.layer2SceneId);
         npcxml = XmlManager.npcConf[npcId];
         this._targetData = {
            "id":npcId,
            "type":AutoType.findNpc
         };
         mapId = GlobalDataManager.instance.heroInfo.mapid;
         if(int(npcxml.@mapid) == mapId && GameScene.getCurrentScene() == GameScene.TOWN && MapId.curMapId != MapId.hilarityMapId)
         {
            this.walkEnd();
         }
         else
         {
            this.isRun = true;
            wFromMapid = int(XmlManager.townConf[GlobalDataManager.instance.heroInfo.mapid].@mapid);
            wToMapid = int(XmlManager.townConf[npcxml.@mapid].@mapid);
            if(int(npcxml.@mapid) != GlobalDataManager.instance.heroInfo.mapid)
            {
               if(wFromMapid - wToMapid == 2 || wToMapid - wFromMapid == 2)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("townTeamFight.10"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px,
                     "runTime":2
                  });
                  return;
               }
               wPaths = this.searchPathForWorldMap(wFromMapid,wToMapid);
               if(!wPaths)
               {
                  trace("配置错误没有路");
                  return;
               }
               this.parsePath(wPaths);
            }
            else
            {
               this._walkPath = [];
            }
            switch(GameScene.getCurrentScene())
            {
               case GameScene.TOWN:
                  AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDMAP);
                  break;
               case GameScene.CLUB:
                  if(int(npcxml.@mapid) != GlobalDataManager.instance.heroInfo.mapid)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDMAP);
                  }
                  else
                  {
                     xml = XmlManager.teleportConf.elements().(@mapid == MapId.clubMapId && @type == ExitType.outClub)[0];
                     AppFacade.instance.sendNotification(NoticeConst.TOWN_GOTOPOINT,{
                        "np":new Point(xml.@tx,xml.@ty),
                        "showAuto":true
                     });
                  }
                  break;
               default:
                  if(int(npcxml.@mapid) != GlobalDataManager.instance.heroInfo.mapid)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDMAP);
                  }
                  else
                  {
                     AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
                  }
            }
         }
      }
      
      public function findCopy(param1:int, param2:int, param3:int) : void
      {
         var xml:XML = null;
         var dxml:XML = null;
         var gpCopyId:int = param1;
         var copyId:int = param2;
         var taskID:int = param3;
         GameScene.closeScene(GameScene.layer3SceneId);
         GameScene.closeScene(GameScene.layer2SceneId);
         xml = XmlManager.teleportConf.elements().(@mapid == GlobalDataManager.instance.heroInfo.mapid)[0];
         this._targetData = {
            "exitId":xml.@id,
            "gpCopyId":gpCopyId,
            "copyId":copyId,
            "type":AutoType.findCopy,
            "taskID":taskID
         };
         this._walkPath = [];
         switch(GameScene.getCurrentScene())
         {
            case GameScene.TOWN:
               this.walkEnd();
               break;
            case GameScene.CLUB:
               this.isRun = true;
               dxml = null;
               dxml = XmlManager.teleportConf.elements().(@mapid == MapId.clubMapId && @type == ExitType.outClub)[0];
               AppFacade.instance.sendNotification(NoticeConst.TOWN_GOTOPOINT,{
                  "np":new Point(dxml.@tx,dxml.@ty),
                  "showAuto":true
               });
               break;
            case GameScene.COPY:
               this.isRun = false;
               if(MainData.getInstance().copyData.currentCopyID != copyId)
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_ENTER_COPY,copyId);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.358")});
               }
               break;
            default:
               this.isRun = true;
               AppFacade.instance.sendNotification(NoticeConst.ENTER_TOWN);
         }
      }
      
      private function start() : void
      {
         var xml:XML = null;
         switch(GameScene.getCurrentScene())
         {
            case GameScene.TOWN:
               AppFacade.instance.sendNotification(NoticeConst.ENTER_WORLDMAP);
               break;
            case GameScene.CLUB:
               xml = null;
               xml = XmlManager.teleportConf.elements().(@mapid == MapId.clubMapId && @type == ExitType.outClub)[0];
               AppFacade.instance.sendNotification(NoticeConst.TOWN_GOTOPOINT,{
                  "np":new Point(xml.@tx,xml.@ty),
                  "showAuto":true
               });
               break;
            case GameScene.COPY:
         }
      }
      
      public function walkNext() : void
      {
         var _loc1_:WorldNode = null;
         if(this._walkPath.length)
         {
            _loc1_ = this._walkPath.shift();
            AppFacade.instance.sendNotification(NoticeConst.WORLDMAP_GOEXIT,_loc1_.exitid);
         }
         else if(GameScene.getCurrentScene() == GameScene.WORLDMAP)
         {
            switch(this._targetData.type)
            {
               case AutoType.findNpc:
                  AppFacade.instance.sendNotification(NoticeConst.WORLDMAP_GOTOWN,XmlManager.npcConf[this._targetData.id].@mapid);
            }
         }
         else
         {
            this.walkEnd();
         }
      }
      
      private function walkEnd() : void
      {
         this.isRun = false;
         var _loc1_:Object = this._targetData;
         switch(_loc1_.type)
         {
            case AutoType.findNpc:
               AppFacade.instance.sendNotification(NoticeConst.TOWN_FIND_NPC,{
                  "id":_loc1_.id,
                  "showAuto":true
               });
               break;
            case AutoType.findCopy:
               AppFacade.instance.sendNotification(NoticeConst.TOWN_FIND_TELEPORT,{
                  "id":_loc1_.exitId,
                  "showAuto":true,
                  "taskID":_loc1_.taskID
               });
         }
      }
   }
}

