package cruise.view.mc
{
   import cruise.manager.CruiseManager;
   import cruise.manager.QuestionData;
   import cruise.proxy.CruiseProxy;
   import cruise.view.mc.component.ShowResouceItem;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import util.Globalization;
   import util.openModule;
   
   public class CruiseMainUI extends Sprite
   {
      
      private var _topLayer:Sprite;
      
      private var _exitBtn:ImgButton;
      
      private var _helpBtn:ImgButton;
      
      private var _printBtn:ImgButton;
      
      private var _configBtn:ImgButton;
      
      private var _resouceLayer:Sprite;
      
      private var _signItem:ShowResouceItem;
      
      private var _mapUI:CruiseMapUI;
      
      private var _throwUI:ThrowUI;
      
      private var _moveNodeArr:Array;
      
      public function CruiseMainUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._mapUI = new CruiseMapUI();
         this.addChild(this._mapUI);
         this._mapUI.addEventListener(CruiseManager.BOAT_MOVE_COMPLETE,this.onBoatMoveComplete);
         var _loc1_:UISkin = UIManager.getUISkin("cruiseTitle");
         _loc1_.x = 50;
         _loc1_.y = 16;
         this.addChild(_loc1_);
         this._topLayer = new Sprite();
         this._topLayer.y = 4;
         this.addChild(this._topLayer);
         this._topLayer.addEventListener(MouseEvent.CLICK,this.onTopLayerClick);
         this._configBtn = new ImgButton(UIManager.getMultiUISkin("cruiseSetBtn"));
         this._configBtn.y = -2;
         this._topLayer.addChild(this._configBtn);
         this._printBtn = new ImgButton(UIManager.getMultiUISkin("gemPrintBtn"));
         this._printBtn.x = this._configBtn.x + this._configBtn.width + 8;
         this._printBtn.y = -2;
         this._topLayer.addChild(this._printBtn);
         this._helpBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         this._helpBtn.x = this._printBtn.x + this._printBtn.width + 8;
         this._helpBtn.y = 2;
         this._topLayer.addChild(this._helpBtn);
         this._exitBtn = new ImgButton(UIManager.getMultiUISkin("btn_return"));
         this._exitBtn.x = this._helpBtn.width + this._helpBtn.x + 8;
         this._topLayer.addChild(this._exitBtn);
         this._topLayer.x = Core.stgW - this._topLayer.width;
         this._resouceLayer = new Sprite();
         this._resouceLayer.x = 24;
         this._resouceLayer.y = 110;
         this.addChild(this._resouceLayer);
         this._signItem = new ShowResouceItem("gift_imprint_stone");
         this._resouceLayer.addChild(this._signItem);
         this._throwUI = new ThrowUI();
         this._throwUI.x = Core.stgW - 564 >> 1;
         this._throwUI.y = Core.stgH - 85;
         this.addChild(this._throwUI);
         this._throwUI.addEventListener(CruiseManager.THROW_EVENT,this.onThrowHandler);
         this._throwUI.addEventListener(CruiseManager.DICE_PLAY_COMPLETE,this.onDicePlayHandler);
         this._throwUI.addEventListener(CruiseManager.SELECT_POINT,this.onSelectPointHandler);
      }
      
      private function onTopLayerClick(param1:MouseEvent) : void
      {
         var _loc3_:CruiseHelpWin = null;
         var _loc4_:DirectionSetWin = null;
         var _loc2_:ImgButton = param1.target as ImgButton;
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_)
         {
            case this._printBtn:
               openModule(ModuleName.MODULE_GEM_SIGNATURE,true,null,true,true);
               break;
            case this._helpBtn:
               _loc3_ = new CruiseHelpWin();
               PopUpCenter.addPopUp(FortuitousWin.WIN_NAME,_loc3_,true,true);
               break;
            case this._exitBtn:
               GameScene.closeScene(GameScene.MYSTERY_SAILING_MODULE);
               if(CruiseProxy.isNeedAddReward)
               {
                  this.onBoatMoveComplete(null);
               }
               break;
            case this._configBtn:
               if(PopUpCenter.containsWin(DirectionSetWin.NAME))
               {
                  PopUpCenter.removePopUp(DirectionSetWin.NAME);
               }
               else
               {
                  _loc4_ = new DirectionSetWin();
                  PopUpCenter.addPopUp(DirectionSetWin.NAME,_loc4_,true,true);
               }
         }
      }
      
      private function onThrowHandler(param1:Event) : void
      {
         this.dispatchEvent(new Event(CruiseManager.THROW_EVENT));
      }
      
      private function onSelectPointHandler(param1:DataEvent) : void
      {
         this.dispatchEvent(new DataEvent(CruiseManager.SELECT_POINT,false,false,param1.data));
      }
      
      private function onBoatMoveComplete(param1:Event) : void
      {
         var _loc7_:Object = null;
         var _loc8_:String = null;
         var _loc9_:Point = null;
         var _loc2_:CruiseProxy = AppFacade.instance.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         this._throwUI.setThrowBtn(_loc2_.surStep <= 0);
         var _loc3_:int = _loc2_.totalStep - _loc2_.surStep;
         var _loc4_:Array = _loc2_.curLineInfoArr;
         var _loc5_:String = "";
         var _loc6_:int = CruiseProxy.rewradStartIndex;
         while(_loc6_ < _loc3_)
         {
            _loc7_ = _loc4_[_loc6_];
            _loc5_ += _loc2_.addReward(_loc7_.reward);
            _loc6_++;
         }
         CruiseProxy.isNeedAddReward = false;
         if(_loc5_ != "")
         {
            this.updateResouceItem(_loc2_.signStone,_loc2_.recoverStone);
            if(_loc2_.addPrintStone > 0)
            {
               _loc9_ = this._signItem.localToGlobal(new Point(125,5));
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"+" + _loc2_.addPrintStone,
                  "textFormat":TextFormatLib.format_0xE0FFFE_20px,
                  "point":_loc9_
               });
               _loc2_.addPrintStone = 0;
            }
            if(_loc2_.addRecoverStone > 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"+" + _loc2_.addRecoverStone,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               _loc2_.addRecoverStone = 0;
            }
            _loc8_ = Globalization.getString("equipment.11") + "\n";
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc8_ + _loc5_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onDicePlayHandler(param1:Event) : void
      {
         var _loc2_:int = this._moveNodeArr.shift();
         var _loc3_:CruiseProxy = AppFacade.instance.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         var _loc4_:Boolean = this._mapUI.popUpChooseWin(_loc2_,_loc3_.surStep);
         var _loc5_:Array = CruiseManager.getNextNodes(_loc2_);
         if(_loc4_)
         {
            return;
         }
         this.updateBoatPosition(this._moveNodeArr);
      }
      
      private function updateBoatPosition(param1:Array) : void
      {
         if(param1 == null || param1.length == 0)
         {
            this._throwUI.setThrowBtn(true);
            return;
         }
         this._mapUI.roleHeaderMove(param1);
      }
      
      public function setSceneData(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:XML = null;
         var _loc7_:FortuitousWin = null;
         var _loc8_:QuestionData = null;
         var _loc9_:Boolean = false;
         this._mapUI.setMapData(param1);
         if(param3 > 0)
         {
            _loc6_ = CruiseManager.getFortuitousXML(param3,param4);
            if(!_loc6_)
            {
               return;
            }
            if(param3 == 1)
            {
               _loc7_ = new FortuitousWin();
               if(PopUpCenter.containsWin(FortuitousWin.WIN_NAME))
               {
                  PopUpCenter.removePopUp(FortuitousWin.WIN_NAME);
               }
               else if(this.parent)
               {
                  _loc8_ = CruiseManager.getQuestionDataById(param4);
                  PopUpCenter.addPopUp(FortuitousWin.WIN_NAME,_loc7_,true,true,_loc8_);
               }
            }
            this._throwUI.setThrowBtn(false);
            this._throwUI.setDicePoint(param5);
         }
         else
         {
            _loc9_ = this._mapUI.popUpChooseWin(param1,param2);
            if(_loc9_)
            {
               this._throwUI.setDicePoint(param5);
               this._throwUI.setThrowBtn(false);
            }
         }
      }
      
      public function updateResouceItem(param1:int, param2:int = 0) : void
      {
         this._signItem.updateNum(param1);
      }
      
      public function updateThrowUI(param1:int, param2:int) : void
      {
         this._throwUI.updateNum(param1,param2);
      }
      
      public function updateThrow(param1:int, param2:int, param3:int, param4:int, param5:int, param6:Array, param7:Boolean) : void
      {
         this._moveNodeArr = param6;
         this._throwUI.updateNum(param4,param5);
         this._throwUI.setThrowBtn(false,param7);
         if(param7)
         {
            this._throwUI.playDice(param3);
         }
         else
         {
            this.onDicePlayHandler(null);
         }
      }
      
      public function playWheel(param1:int, param2:Array, param3:int) : void
      {
         if(param3 == 0 && CruiseManager.isOpenCruiseEffect)
         {
            this._mapUI.setWheelMove(param1,param2);
         }
         else
         {
            this.updateBoatPosition(param2);
         }
      }
      
      public function answerQuestion(param1:Array) : void
      {
         var _loc6_:Point = null;
         this._moveNodeArr = param1;
         var _loc2_:CruiseProxy = AppFacade.instance.retrieveProxy(CruiseProxy.NAME) as CruiseProxy;
         if(_loc2_.addPrintStone > 0)
         {
            _loc6_ = this._signItem.localToGlobal(new Point(125,5));
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"+" + _loc2_.addPrintStone,
               "textFormat":TextFormatLib.format_0xE0FFFE_20px,
               "point":_loc6_
            });
            _loc2_.addPrintStone = 0;
         }
         var _loc3_:int = this._moveNodeArr.shift();
         var _loc4_:Boolean = this._mapUI.popUpChooseWin(_loc3_,_loc2_.surStep);
         var _loc5_:Array = CruiseManager.getNextNodes(_loc3_);
         if(_loc4_)
         {
            return;
         }
         this.updateBoatPosition(this._moveNodeArr);
      }
      
      public function stageResize() : void
      {
         this._topLayer.x = Core.stgW - this._topLayer.width;
         this._mapUI.x = Core.stgW - this._mapUI.width >> 1;
         this._mapUI.y = Core.stgH - this._mapUI.height >> 1;
         this._throwUI.x = Core.stgW - this._throwUI.width >> 1;
         this._throwUI.y = Core.stgH - 85;
      }
      
      public function dispose() : void
      {
         this._mapUI.disposeRole();
      }
   }
}

