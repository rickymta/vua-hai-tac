package game.core.scene
{
   import flash.utils.Dictionary;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.WindowModel;
   
   public final class GameScene
   {
      
      private static var _index:int;
      
      private static var _currentScene:int;
      
      private static var _moduleParams:ModuleParams;
      
      private static var _leaveComFn:Function;
      
      private static var _callData:Object;
      
      private static var _currentLayer:int;
      
      private static var _closeUiNames:Array = [];
      
      public static const TOWN:int = 1;
      
      public static const COPY:int = 2;
      
      public static const BATTLE:int = 3;
      
      public static const RESAREA:int = 4;
      
      public static const WORLDMAP:int = 5;
      
      public static const PORT:int = 6;
      
      public static const SAILBOAT:int = 7;
      
      public static const CLUB:int = 8;
      
      public static const BATTLEFILED:int = 9;
      
      public static const TREASURE:int = 10;
      
      public static const WORLDBOSS:int = 11;
      
      public static const GAMEARENA:int = 12;
      
      public static const MAKEEQUIPMENT:int = 13;
      
      public static const TEAMWAR:int = 14;
      
      public static const ELITECOPY:int = 15;
      
      public static const PIRATE_BATTLE_FIELD_MODULE:int = 16;
      
      public static const SEAFIGHT:int = 17;
      
      public static const CHALLENGE:int = 18;
      
      public static const HEROCOPY:int = 19;
      
      public static const MODULE_SOUL:int = 20;
      
      public static const MODULE_EXPLORE:int = 21;
      
      public static const ALLBLUE:int = 22;
      
      public static const PETFARM:int = 23;
      
      public static const BREEDFISH:int = 24;
      
      public static const SERVICE_CHALLENGE:int = 25;
      
      public static const SERVICE_CHALLENGE_WORSHIP:int = 26;
      
      public static const NEW_WORLD_MINE_MODULE:int = 27;
      
      public static const TOWER_FIGHT_STAGE:int = 28;
      
      public static const TOWN_FOR_TEAM:int = 29;
      
      public static const CARD:int = 30;
      
      public static const DEVIL_FRUIT_TREE_MODULE:int = 31;
      
      public static const MODULE_CRYSTAL:int = 32;
      
      public static const SERVICE_GUILDWAR:int = 33;
      
      public static const MODULE_GUILDWORSHIPWINDOW:int = 34;
      
      public static const BLOODY_WAR:int = 35;
      
      public static const MODULE_PUSHCOPY_MATCH:int = 36;
      
      public static const ATTACK_ON_GENERALS_FIGHT_MODULE:int = 37;
      
      public static const ATTACK_ON_GENERALS_TEAM_MODULE:int = 38;
      
      public static const MYSTERY_SAILING_MODULE:int = 39;
      
      public static const TEAM_CONQUEST_WINDOW:int = 40;
      
      public static const TEAM_CHALLENGE_SCENCE_WINDOW:int = 41;
      
      public static const MODULE_CROSSTEAMWORSHIPWINDOW:int = 42;
      
      public static const MANLY_MODULE:int = 43;
      
      public static const SEA_SOUL:int = 44;
      
      public static const CROSS_SERVER_SHIP_FIGHT_MODULE:int = 45;
      
      public static const PIRATE_ARENA_BATTLE:int = 46;
      
      public static const ELEMENT_SYSYTEM_MODULE:int = 47;
      
      public static const EXPEDITIONWORD:int = 48;
      
      public static const SPIRIT_FOREST:int = 49;
      
      public static const PEAKEDNESS:int = 50;
      
      public static const KINGPEAKSERVICE:int = 51;
      
      public static const KINGPEAKMAINSENCE:int = 53;
      
      public static const HALLOFFAMEMAINSENCE:int = 54;
      
      public static const PERTNERORDEAL:int = 55;
      
      private static var _hideChatPanelScenes:Array = [COPY,BATTLE,TEAMWAR,CARD];
      
      private static var _showChatPanelScenes:Array = [1,CHALLENGE,SERVICE_CHALLENGE,SERVICE_GUILDWAR];
      
      private static var _layer1SceneId:int = -1;
      
      private static var _layer2SceneId:int = -1;
      
      private static var _layer3SceneId:int = -1;
      
      private static var _sceneList:Vector.<Array> = Vector.<Array>([]);
      
      private static var _facade:AppFacade = AppFacade.instance;
      
      private static var _dic_msgLeave:Dictionary = new Dictionary();
      
      private static var _prevSid:int = 10000;
      
      private static var noHandleUINames:Array = [ModuleName.module_TownSmallMap,ModuleName.module_WorldBossCdPane,ModuleName.module_WorldBossHeaderPane,ModuleName.module_WorldBossRankPane,ModuleName.module_WorldBossStatistics,ModuleName.module_guildFeastTip,ModuleName.MODULE_PIRATE_ARENA_WIN,ModuleName.MODULE_INTEGRALSETTLEMENT];
      
      GameScene.init();
      
      public function GameScene()
      {
         super();
      }
      
      public static function get prevSid() : int
      {
         return _prevSid;
      }
      
      public static function set prevSid(param1:int) : void
      {
         _prevSid = param1;
      }
      
      public static function get layer1SceneId() : int
      {
         return _layer1SceneId;
      }
      
      public static function get layer2SceneId() : int
      {
         return _layer2SceneId;
      }
      
      public static function get layer3SceneId() : int
      {
         return _layer3SceneId;
      }
      
      public static function getCurrentScene() : int
      {
         return _currentScene;
      }
      
      public static function init() : void
      {
         var _loc1_:XML = GameSceneConfig.GAMESCENEXML;
         var _loc2_:int = _loc1_.scene.length();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc1_.scene[_loc3_].@exit != "")
            {
               addLeaveMsg(_loc1_.scene[_loc3_].@id,NetConst[_loc1_.scene[_loc3_].@exit]);
            }
            _loc3_ += 1;
         }
         _closeUiNames = [];
         var _loc4_:Array = String(_loc1_.closeModule[0].@name).split(",");
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _closeUiNames.push(ModuleName[_loc4_[_loc6_]]);
            _loc6_ += 1;
         }
      }
      
      public static function loadScene(param1:int, param2:Function = null, param3:Function = null) : void
      {
         var _loc4_:Array = [];
         var _loc5_:XML = getSceneXML(param1);
         var _loc6_:Array = [];
         if(String(_loc5_.@relation) != "")
         {
            _loc6_ = String(_loc5_.@relation).split(",");
         }
         var _loc7_:String = ModuleName[getModuleNameForSceneId(param1)];
         var _loc8_:int = int(_loc6_.length);
         var _loc9_:int = 0;
         while(_loc9_ < _loc8_)
         {
            if(!ModuleManager.instance.readyModule(ModuleName[_loc6_[_loc9_]]))
            {
               _loc4_.push(ModuleName[_loc6_[_loc9_]]);
            }
            _loc9_ += 1;
         }
         if(!ModuleManager.instance.readyModule(_loc7_))
         {
            _loc4_.push(_loc7_);
         }
         if(_loc4_.length > 0)
         {
            LoadScene.getInstance().loadScene(param1,_loc4_,param2);
         }
         else
         {
            param2();
         }
      }
      
      public static function openNewScene(param1:int, param2:* = null) : void
      {
         _moduleParams = _moduleParams || new ModuleParams("");
         _moduleParams.moduleName = ModuleName[getModuleNameForSceneId(param1)];
         PopUpCenter.closeAllWindowWithout([ModuleName.MODULE_SHOWRECRUITHEROWIN,ModuleName.module_ActivityTeamChooserWindow,ModuleName.MODULE_INTEGRALSETTLEMENT]);
         _moduleParams.action = ModuleParams.act_Open;
         _moduleParams.isCenter = true;
         _moduleParams.isModel = true;
         _moduleParams.data = param2;
         _facade.sendNotification(NoticeConst.HANDLE_MODULE,_moduleParams);
         AppFacade.instance.sendNotification(NoticeConst.SCENE_CHANGE);
      }
      
      public static function addLeaveMsg(param1:int, param2:String) : void
      {
         _dic_msgLeave[param1] = param2;
      }
      
      public static function leaveSceneCheck(param1:Function, param2:Object = null) : void
      {
         GameScene._leaveComFn = param1;
         GameScene._callData = param2;
         if(leaveScene(_currentScene))
         {
            return;
         }
         leaveComplete();
      }
      
      public static function getModuleNameForSceneId(param1:int) : String
      {
         return getSceneXML(param1).@name;
      }
      
      public static function enterScene(param1:int, param2:Object = null) : void
      {
         var checkComplete:Function = null;
         var sceneID:int = param1;
         var moduleParamData:Object = param2;
         checkComplete = function():void
         {
            switchToScene(sceneID,moduleParamData);
            if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK))
            {
               PopUpCenter.getWinByName(ModuleName.COPY_HOOKON_ATTACK).visible = false;
            }
            if(PopUpCenter.containsWin(ModuleName.module_mopup_attack_Team))
            {
               PopUpCenter.getWinByName(ModuleName.module_mopup_attack_Team).visible = false;
            }
            if(PopUpCenter.containsWin(ModuleName.module_ActivityTeamChooserWindow))
            {
               PopUpCenter.getWinByName(ModuleName.module_ActivityTeamChooserWindow).visible = false;
            }
         };
         loadSceneAndLeaveCheck(sceneID,checkComplete);
      }
      
      public static function loadSceneAndLeaveCheck(param1:int, param2:Function = null) : void
      {
         var loadComplete:Function = null;
         var sceneID:int = param1;
         var onComplete:Function = param2;
         loadComplete = function():void
         {
            var gotoSceneLayer:int = getLayerNum(sceneID);
            var curSceneLayer:int = getLayerNum(_currentScene);
            if(gotoSceneLayer == 1 || curSceneLayer == 2 && gotoSceneLayer == 2)
            {
               if(_layer1SceneId == CLUB || _layer1SceneId == TOWN || _layer1SceneId == WORLDBOSS)
               {
                  AppFacade.instance.sendNotification(NoticeConst.LEAVE_TOWN_SCENE);
               }
               leaveSceneCheck(function():void
               {
                  if(onComplete != null)
                  {
                     onComplete();
                  }
               });
            }
            else if(onComplete != null)
            {
               onComplete();
            }
         };
         loadScene(sceneID,loadComplete);
      }
      
      public static function switchToScene(param1:int, param2:Object = null) : void
      {
         _currentLayer = getLayerNum(param1);
         _currentScene = param1;
         Object(Core.mainView).showGame(_currentLayer);
         if(_currentLayer == -1)
         {
            throw new Error("没有该场景" + param1);
         }
         if(_currentLayer == 1)
         {
            closeScene(_layer1SceneId);
            _layer1SceneId = param1;
         }
         if(_currentLayer == 2)
         {
            if(_layer3SceneId != -1)
            {
               closeCurrentScene(_layer3SceneId);
               _layer3SceneId = -1;
            }
            if(_layer2SceneId != -1)
            {
               closeCurrentScene(_layer2SceneId);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.HIDE_SCENE + "_" + ModuleName[getModuleNameForSceneId(_layer1SceneId)]);
            }
            _layer2SceneId = param1;
         }
         if(_currentLayer == 3)
         {
            if(_layer3SceneId != -1)
            {
               closeCurrentScene(_layer3SceneId);
            }
            else if(_layer2SceneId != -1)
            {
               AppFacade.instance.sendNotification(NoticeConst.HIDE_SCENE + "_" + ModuleName[getModuleNameForSceneId(_layer2SceneId)]);
            }
            else if(_layer1SceneId != -1)
            {
               AppFacade.instance.sendNotification(NoticeConst.HIDE_SCENE + "_" + ModuleName[getModuleNameForSceneId(_layer1SceneId)]);
            }
            _layer3SceneId = param1;
         }
         openNewScene(param1,param2);
         switchSceneUpdateUI(param1);
         if(param1 == ELITECOPY)
         {
            AppFacade.instance.sendNotification(NoticeConst.CHANGE_ELITECOPY);
         }
         if(param1 == SAILBOAT)
         {
            AppFacade.instance.sendNotification(NoticeConst.CHANGE_ELITECOPY);
         }
         if(param1 == GAMEARENA || param1 == RESAREA || param1 == PORT || param1 == COPY || param1 == ALLBLUE || param1 == CLUB || param1 == WORLDBOSS || param1 == HEROCOPY)
         {
            AppFacade.instance.sendNotification(NoticeConst.CHANGE_ELITECOPY);
         }
         AppFacade.instance.sendNotification(NoticeConst.SCENE_CHANGE);
      }
      
      public static function closeScene(param1:int) : void
      {
         var _loc2_:WindowModel = null;
         _currentLayer = getLayerNum(param1);
         if(currentLayer == -1)
         {
            return;
         }
         closeCurrentScene(param1);
         if(_currentLayer == 1)
         {
            if(_layer2SceneId != -1)
            {
               closeCurrentScene(_layer2SceneId);
               _layer2SceneId = -1;
            }
            if(_layer3SceneId != -1)
            {
               closeCurrentScene(_layer3SceneId);
               _layer3SceneId = -1;
            }
         }
         if(_currentLayer == 2)
         {
            if(_layer3SceneId != -1)
            {
               closeCurrentScene(_layer3SceneId);
               _layer3SceneId = -1;
            }
            _currentScene = _layer1SceneId;
            Object(Core.mainView).showGame(1);
            switchSceneUpdateUI(_layer1SceneId);
            AppFacade.instance.sendNotification(NoticeConst.BACK_SCENE + "_" + ModuleName[getModuleNameForSceneId(_layer1SceneId)]);
            _layer2SceneId = -1;
         }
         if(_currentLayer == 3)
         {
            if(_layer2SceneId != -1)
            {
               _currentScene = _layer2SceneId;
               Object(Core.mainView).showGame(2);
               switchSceneUpdateUI(_layer2SceneId);
               AppFacade.instance.sendNotification(NoticeConst.BACK_SCENE + "_" + ModuleName[getModuleNameForSceneId(_layer2SceneId)]);
            }
            else
            {
               _currentScene = _layer1SceneId;
               Object(Core.mainView).showGame(1);
               switchSceneUpdateUI(_layer1SceneId);
               AppFacade.instance.sendNotification(NoticeConst.BACK_SCENE + "_" + ModuleName[getModuleNameForSceneId(_layer1SceneId)]);
            }
            _layer3SceneId = -1;
         }
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_ATTACK) && _currentScene == 1)
         {
            PopUpCenter.getWinByName(ModuleName.COPY_HOOKON_ATTACK).visible = true;
         }
         if(PopUpCenter.containsWin(ModuleName.module_mopup_attack_Team) && (_currentScene == 1 || _currentScene == 8))
         {
            PopUpCenter.getWinByName(ModuleName.module_mopup_attack_Team).visible = true;
         }
         if(PopUpCenter.containsWin(ModuleName.COPY_HOOKON_OVER) && _currentScene == 1)
         {
            PopUpCenter.getWinByName(ModuleName.COPY_HOOKON_OVER).visible = true;
         }
         if(PopUpCenter.containsWin(ModuleName.module_ActivityTeamChooserWindow) && _currentScene == 1)
         {
            _loc2_ = PopUpCenter.getWinByName(ModuleName.module_ActivityTeamChooserWindow);
            if(param1 == TEAMWAR)
            {
               _loc2_.visible = true;
            }
            else
            {
               _loc2_.close();
            }
         }
         if(param1 == ELITECOPY)
         {
            AppFacade.instance.sendNotification(NoticeConst.CHANGE_ELITECOPY);
         }
         if(param1 == HEROCOPY)
         {
            AppFacade.instance.sendNotification(NoticeConst.CHANGE_HEROCOPY);
         }
         AppFacade.instance.sendNotification(NoticeConst.SCENE_CHANGE);
      }
      
      private static function leaveComplete(param1:SocketDataEvent = null) : void
      {
         if(GameScene._leaveComFn == null)
         {
            return;
         }
         GameScene._leaveComFn.call(null,GameScene._callData,param1);
         GameScene._leaveComFn = null;
         GameScene._callData = null;
      }
      
      private static function leaveScene(param1:int) : Boolean
      {
         if(_dic_msgLeave[param1])
         {
            sendLeave(_dic_msgLeave[param1]);
            return true;
         }
         return false;
      }
      
      private static function sendLeave(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LEAVE_SCENE,leaveResponse);
         BabelTimeSocket.getInstance().sendMessage(param1,new SocketCallback(NetConst.RE_LEAVE_SCENE));
      }
      
      private static function leaveResponse(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LEAVE_SCENE,leaveResponse);
         leaveComplete(param1);
      }
      
      private static function getSceneXML(param1:int) : XML
      {
         var sceneId:int = param1;
         return GameSceneConfig.GAMESCENEXML.scene.(@id == sceneId)[0];
      }
      
      private static function closeCurrentScene(param1:int) : void
      {
         _moduleParams = _moduleParams || new ModuleParams("");
         _moduleParams.moduleName = ModuleName[getModuleNameForSceneId(param1)];
         _moduleParams.action = ModuleParams.act_Close;
         _facade.sendNotification(NoticeConst.HANDLE_MODULE,_moduleParams);
      }
      
      private static function switchSceneUpdateUI(param1:int) : void
      {
         _facade.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_OtherUserInfoBox,ModuleParams.act_Close));
         _facade.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_UserStateModule,ModuleParams.act_Open));
         var _loc2_:XML = getSceneXML(param1);
         var _loc3_:Array = [];
         if(String(_loc2_.@relation) != "")
         {
            _loc3_ = String(_loc2_.@relation).split(",");
         }
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc3_[_loc4_] = ModuleName[_loc3_[_loc4_]];
            _loc4_++;
         }
         var _loc5_:ModuleParams = null;
         var _loc6_:String = "";
         var _loc7_:int = 0;
         var _loc8_:uint = _closeUiNames.length;
         var _loc9_:uint = 0;
         while(_loc9_ < _loc8_)
         {
            _loc6_ = _closeUiNames[_loc9_];
            if(noHandleUINames.indexOf(_loc6_) == -1)
            {
               _loc5_ = new ModuleParams(_loc6_);
               if(ModuleManager.instance.chkModuleIsOpen(_loc6_))
               {
                  if(_loc3_.indexOf(_loc9_) == -1)
                  {
                     _loc5_.action = ModuleParams.act_Close;
                     _facade.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
                  }
               }
               else if(_loc3_.indexOf(_loc9_) != -1)
               {
                  _loc5_.action = ModuleParams.act_Open;
                  _facade.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
               }
            }
            _loc9_++;
         }
         var _loc10_:int = 0;
         while(_loc10_ < _loc3_.length)
         {
            _loc5_ = new ModuleParams(_loc3_[_loc10_]);
            _loc5_.action = ModuleParams.act_Open;
            _facade.sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
            _loc10_++;
         }
         if(_hideChatPanelScenes.indexOf(param1) != -1)
         {
            AppFacade.instance.sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         }
         if(_showChatPanelScenes.indexOf(param1) != -1)
         {
            AppFacade.instance.sendNotification(NoticeConst.SHOW_CHAT_PANEL);
         }
      }
      
      private static function getLayerNum(param1:int) : int
      {
         if(param1 <= 0)
         {
            return -1;
         }
         return int(getSceneXML(param1).@layer);
      }
      
      public static function setCurrentScene(param1:int, param2:* = null) : void
      {
         _setCurrentScene(param1,param2);
         _sceneList = _sceneList.slice(0,_index);
         var _loc4_:int = int(_index + 1);
         _index = _loc4_;
         _sceneList.push([param1,param2]);
      }
      
      private static function _setCurrentScene(param1:int, param2:* = null) : void
      {
         closeCurrentScene(_currentScene);
         _currentScene = param1;
         openNewScene(_currentScene,param2);
      }
      
      public static function undo(param1:Function = null) : void
      {
         var _loc2_:Array = null;
         if(_index > 0)
         {
            _loc2_ = _sceneList[--_index - 1];
            _setCurrentScene(_loc2_[0],_loc2_[1]);
         }
         else
         {
            param1 && param1();
         }
      }
      
      public static function redo(param1:Function = null) : void
      {
         var _loc2_:Array = null;
         if(_index < _sceneList.length)
         {
            _loc2_ = _sceneList[++_index - 1];
            _setCurrentScene(_loc2_[0],_loc2_[1]);
         }
         else
         {
            param1 && param1();
         }
      }
      
      public static function get currentLayer() : int
      {
         return _currentLayer;
      }
      
      public static function get isOpenFullScreenScene() : Boolean
      {
         return getLayerNum(_currentScene) == 2 || getLayerNum(_currentScene) == 3;
      }
      
      public static function getHideNoticeName(param1:String) : String
      {
         return NoticeConst.HIDE_SCENE + "_" + param1;
      }
      
      public static function getBackNoticeName(param1:String) : String
      {
         return NoticeConst.BACK_SCENE + "_" + param1;
      }
   }
}

