package cruise.view.mc
{
   import cruise.manager.CruiseIslandData;
   import cruise.manager.CruiseManager;
   import cruise.manager.QuestionData;
   import cruise.proxy.CruiseProxy;
   import cruise.view.mc.component.CruiseIslandMc;
   import cruise.view.mc.component.WheelPointer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.effects.FloatBehavior;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CruiseMapUI extends Sprite
   {
      
      private var _mapBg:UISkin;
      
      private var _islandLayer:Sprite;
      
      private var _islandArr:Array = [];
      
      private var _moveNodeArr:Array;
      
      private var _curIsland:CruiseIslandMc;
      
      private var _wheel:WheelPointer;
      
      private var _roleHeader:MovieClip;
      
      private var _boatDirection:int = 1;
      
      private var _preNode:int = 0;
      
      public function CruiseMapUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:CruiseIslandData = null;
         var _loc5_:CruiseIslandMc = null;
         this._mapBg = UIManager.getUISkin("cruiseMapBg");
         this.addChild(this._mapBg);
         this._islandLayer = new Sprite();
         this._islandLayer.x = 250;
         this._islandLayer.y = 145;
         this.addChild(this._islandLayer);
         var _loc1_:XML = XmlManager.getXml("cruiseMap");
         for each(_loc2_ in _loc1_.children())
         {
            _loc4_ = new CruiseIslandData();
            _loc4_.id = int(_loc2_.@id);
            _loc4_.islandUrl = _loc2_.@down;
            _loc4_.typeUrl = _loc2_.@up;
            _loc4_.islandName = _loc2_.@name;
            _loc4_.islandDesc = _loc2_.@info;
            _loc4_.islandReward = _loc2_.@rewardType;
            _loc4_.islandBgUrl = _loc2_.@floor;
            _loc4_.nextNode = String(_loc2_.@nextId).split("|");
            _loc4_.position = String(_loc2_.@islandPoint).split(",");
            _loc5_ = new CruiseIslandMc();
            _loc5_.islandData = _loc4_;
            _loc5_.x = _loc4_.position[0];
            _loc5_.y = _loc4_.position[1];
            this._islandLayer.addChild(_loc5_);
            this._islandArr.push(_loc5_);
         }
         _loc3_ = int(MainData.getInstance().userData.utid);
         this._roleHeader = AssetManager.getMc("CruiseHeroHeader" + _loc3_);
         this._roleHeader.mouseChildren = false;
         this._roleHeader.mouseEnabled = false;
         this.stopRoleHeader(this._roleHeader);
         this._wheel = new WheelPointer();
         this._wheel.addEventListener(CruiseManager.POINTER_MOVE_COMPLETE,this.onPointerMoveComplete);
      }
      
      private function stopRoleHeader(param1:MovieClip) : void
      {
         param1.stop();
         param1["worldHeroShow"].stop();
         param1["worldHeroShow"].visible = false;
         param1["worldHeroHide"].stop();
         param1["worldHeroHide"].visible = false;
         param1["worldHeroPos"].stop();
         param1["worldHeroPos"].visible = false;
      }
      
      private function onPointerMoveComplete(param1:Event) : void
      {
         this.startRoleMove();
      }
      
      private function startRoleMove() : void
      {
         var point:Point;
         var toNode:int = 0;
         var hideMc:MovieClip = null;
         var showMc:MovieClip = null;
         var hideFrameHandler:Function = null;
         hideFrameHandler = function(param1:Event):void
         {
            if(hideMc.currentFrame == hideMc.totalFrames)
            {
               hideMc.stop();
               hideMc.visible = false;
               roleMoveOneComplete(toNode);
               hideMc.removeEventListener(Event.ENTER_FRAME,hideFrameHandler);
            }
         };
         if(CruiseManager.isOpenCruiseEffect)
         {
            toNode = this._moveNodeArr.shift();
         }
         else
         {
            toNode = this._moveNodeArr.pop();
            this._moveNodeArr.length = 0;
         }
         this._curIsland = this.getIslandByNodeId(toNode);
         point = this._curIsland.localToGlobal(new Point(0,0));
         this._roleHeader.x = point.x;
         this._roleHeader.y = point.y;
         this.stopRoleHeader(this._roleHeader);
         if(this._moveNodeArr.length == 0)
         {
            this.roleMoveOneComplete(toNode);
            return;
         }
         hideMc = this._roleHeader["worldHeroHide"] as MovieClip;
         hideMc.gotoAndPlay(1);
         hideMc.visible = true;
         hideMc.addEventListener(Event.ENTER_FRAME,hideFrameHandler);
         BehaviorManager.getInstance().removeBehavior(FloatBehavior,hideMc);
      }
      
      private function roleMoveOneComplete(param1:int) : void
      {
         var _loc3_:Point = null;
         var _loc4_:CruiseProxy = null;
         var _loc5_:XML = null;
         var _loc6_:FortuitousWin = null;
         var _loc7_:QuestionData = null;
         this._preNode = param1;
         var _loc2_:Array = CruiseManager.getNextNodes(param1);
         if(this._moveNodeArr.length == 0)
         {
            this._curIsland = this.getIslandByNodeId(param1);
            this._curIsland.isSelect = true;
            _loc3_ = this._curIsland.localToGlobal(new Point(0,0));
            this._roleHeader.x = _loc3_.x;
            this._roleHeader.y = _loc3_.y;
            this.stopRoleHeader(this._roleHeader);
            this._roleHeader["worldHeroPos"].visible = true;
            this._roleHeader["worldHeroPos"].gotoAndPlay(1);
            dispatchEvent(new Event(CruiseManager.BOAT_MOVE_COMPLETE));
            _loc4_ = AppFacade.instance.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
            if(_loc4_.curFortuitousType > 0)
            {
               _loc5_ = CruiseManager.getFortuitousXML(_loc4_.curFortuitousType,_loc4_.curFortuitousId);
               if(!_loc5_)
               {
                  return;
               }
               if(_loc4_.curFortuitousType == 1)
               {
                  _loc6_ = new FortuitousWin();
                  if(PopUpCenter.containsWin(FortuitousWin.WIN_NAME))
                  {
                     PopUpCenter.removePopUp(FortuitousWin.WIN_NAME);
                  }
                  else if(this.parent)
                  {
                     _loc7_ = CruiseManager.getQuestionDataById(_loc4_.curFortuitousId);
                     PopUpCenter.addPopUp(FortuitousWin.WIN_NAME,_loc6_,true,true,_loc7_);
                  }
               }
            }
            else
            {
               this.popUpChooseWin(param1,_loc4_.surStep);
            }
            return;
         }
         this.startRoleMove();
      }
      
      private function getIslandByNodeId(param1:int) : CruiseIslandMc
      {
         var _loc2_:CruiseIslandMc = null;
         if(this._curIsland)
         {
            this._curIsland.isSelect = false;
         }
         for each(_loc2_ in this._islandArr)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function popGoldCostWin(param1:int) : void
      {
         var clickCheckHandler:Function;
         var costGold:int = 0;
         var userGold:Number = 0;
         var cancelHandler:Function = null;
         var check:Function = null;
         var confirmWin:ConfirmSwitchShowWindow = null;
         var selDir:int = param1;
         cancelHandler = function():void
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
         };
         check = function():void
         {
            if(userGold == 0 || userGold < costGold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mystreySail.15"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,selDir);
            }
         };
         costGold = CruiseManager.getChooseDirectionGold(selDir);
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(selDir == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_CHOOSE_DIRECTION_CRUISE,0);
            return;
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.SELECT_DIRECTION_CRUISE))
         {
            check();
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.SELECT_DIRECTION_CRUISE,confirmWin.cbAlertAgain.isCheck);
               AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            confirmWin = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowCruiseChoose") as ConfirmSwitchShowWindow;
            confirmWin && (confirmWin.cbAlertAgain.isCheck = false);
            confirmWin = PopUpCenter.confirmSwitchShowWin(this,"CruiseChoose",StringUtil.substitute(Globalization.getString("mystreySail.25"),costGold),check,cancelHandler,0,true);
            (confirmWin.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,clickCheckHandler);
         }
      }
      
      public function setMapData(param1:int) : void
      {
         this._curIsland = this.getIslandByNodeId(param1);
         this._curIsland.isSelect = true;
         var _loc2_:Point = this._curIsland.localToGlobal(new Point(0,0));
         this.stopRoleHeader(this._roleHeader);
         this._roleHeader.x = _loc2_.x;
         this._roleHeader.y = _loc2_.y;
         this.addChild(this._roleHeader);
         this._roleHeader["worldHeroPos"].visible = true;
         this._roleHeader["worldHeroPos"].gotoAndPlay(1);
      }
      
      public function roleHeaderMove(param1:Array) : void
      {
         var _loc2_:CruiseProxy = AppFacade.instance.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         this._moveNodeArr = param1;
         this._curIsland.isSelect = false;
         this.startRoleMove();
      }
      
      public function popUpChooseWin(param1:int, param2:int) : Boolean
      {
         var _loc4_:Array = null;
         var _loc5_:CommonProxy = null;
         var _loc6_:Array = null;
         var _loc7_:Boolean = false;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:ChooseDirectionWin = null;
         var _loc3_:Array = CruiseManager.getNextNodes(param1);
         if(_loc3_.length > 1 && param2 > 0)
         {
            _loc4_ = CruiseManager.ramifyIsland();
            _loc5_ = AppFacade.instance.retrieveProxy(CommonProxy.NAME) as CommonProxy;
            _loc6_ = _loc5_.userConfigDic[CruiseManager.CHOOSE_DIRECTION_CONFIG];
            _loc8_ = 0;
            if(_loc6_ == null || _loc6_.length == 0)
            {
               _loc7_ = true;
            }
            else
            {
               _loc9_ = _loc4_.indexOf(param1);
               _loc10_ = _loc6_[_loc9_];
               _loc11_ = _loc10_.split(",");
               if(int(_loc11_[0]) == 1 || int(_loc11_[1]) != -1)
               {
                  _loc7_ = false;
                  _loc8_ = int(_loc11_[1]);
               }
               else
               {
                  _loc7_ = true;
               }
            }
            if(_loc7_ && Boolean(this.parent))
            {
               _loc12_ = new ChooseDirectionWin();
               PopUpCenter.addPopUp(ChooseDirectionWin.NAME,_loc12_,true,true,param1);
            }
            else
            {
               this.popGoldCostWin(_loc8_);
            }
            return true;
         }
         return false;
      }
      
      public function setWheelMove(param1:int, param2:Array) : void
      {
         var nodeXML:XML = null;
         var nextIds:Array = null;
         var sPoint:Point = null;
         var ePoint:Point = null;
         var direction:Number = NaN;
         var node:int = param1;
         var moveToNodeArr:Array = param2;
         this._moveNodeArr = moveToNodeArr;
         nodeXML = XmlManager.getXml("cruiseMap").children().(@id == node)[0];
         nextIds = String(nodeXML.@nextId).split("|");
         sPoint = CruiseManager.getNodePointById(node);
         ePoint = CruiseManager.getNodePointById(this._moveNodeArr[0]);
         if(nextIds.length > 1)
         {
            this._wheel.x = sPoint.x - this._wheel.width / 2;
            this._wheel.y = sPoint.y - this._wheel.height / 2;
            this._islandLayer.addChild(this._wheel);
            direction = CruiseManager.getDirection(sPoint,ePoint);
            this._wheel.beginTurn(direction);
         }
      }
      
      public function disposeRole() : void
      {
         this.stopRoleHeader(this._roleHeader);
         this._roleHeader.parent && this._roleHeader.parent.removeChild(this._roleHeader);
         this._roleHeader = null;
         this._wheel.dispose();
      }
   }
}

