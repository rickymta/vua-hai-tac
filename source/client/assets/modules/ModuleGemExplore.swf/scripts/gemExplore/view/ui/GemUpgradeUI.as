package gemExplore.view.ui
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.ui.Mouse;
   import flash.utils.Dictionary;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.GemMazeHelpWin;
   import gemExplore.view.ui.component.GemExplodeSpace;
   import gemExplore.view.ui.component.IntegralGem;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.ButtonBehavior;
   import util.Globalization;
   
   public class GemUpgradeUI extends Sprite
   {
      
      private static const GEM_MOUSE:String = "GemMazeMouse";
      
      private var _topUILayer:Sprite;
      
      private var _gemFuseBtn:ImgButton;
      
      private var _gridLayer:Sprite;
      
      private var _spaceLayer:Sprite;
      
      private var _surplusLabel:Label;
      
      private var _scoreLabelValue:Label;
      
      private var _effectList:Array = [];
      
      private var _curExpValue:Label;
      
      private var _curCreamValue:Label;
      
      private var _gridRect:Rectangle;
      
      private var _explodeSpaceArr:Array = [];
      
      private var _selectSpace:GemExplodeSpace;
      
      private var _selectGrid:IntegralGem;
      
      private var _mouseTipsLayer:Sprite;
      
      private var _gemMouse:Bitmap;
      
      private var _getIntegralTips:Label;
      
      private var _upgradeBtn:Button;
      
      public var scoreSp:Sprite;
      
      public var gemsDic:Dictionary = new Dictionary();
      
      public var selectGridHandler:Function;
      
      public var cancelGridHandler:Function;
      
      public var clickGridHandler:Function;
      
      public var upgradeHandler:Function;
      
      public var isCanSelect:Boolean = true;
      
      private var count:int = 0;
      
      public function GemUpgradeUI()
      {
         var _loc14_:Label = null;
         var _loc15_:GemExplodeSpace = null;
         super();
         this._mouseTipsLayer = new Sprite();
         this._gemMouse = AssetManager.getImg("gemMazeMouse");
         this._mouseTipsLayer.addChild(this._gemMouse);
         var _loc1_:int = ExploreUtil.getCanSeeTotalScoreVip();
         var _loc2_:int = int(MainData.getInstance().userData.vip);
         if(_loc2_ >= _loc1_)
         {
            _loc14_ = new Label(Globalization.getString("explore.129"),TextFormatLib.format_0x00FF00_12px);
            _loc14_.x = this._gemMouse.width;
            _loc14_.y = 20;
            this._mouseTipsLayer.addChild(_loc14_);
            this._getIntegralTips = new Label("",TextFormatLib.format_0xFFF600_12px);
            this._getIntegralTips.x = _loc14_.x + _loc14_.width;
            this._getIntegralTips.y = 20;
            this._mouseTipsLayer.addChild(this._getIntegralTips);
         }
         this._topUILayer = new Sprite();
         this.addChild(this._topUILayer);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc3_.setSize(530,90);
         this._topUILayer.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("explore.115"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc4_.x = 27;
         _loc4_.y = 12;
         this._topUILayer.addChild(_loc4_);
         this.scoreSp = new Sprite();
         this.scoreSp.x = 90;
         this.scoreSp.y = 14;
         this._topUILayer.addChild(this.scoreSp);
         var _loc5_:Label = new Label(Globalization.getString("explore.94"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc5_.x = 27;
         _loc5_.y = 36;
         this._topUILayer.addChild(_loc5_);
         this._surplusLabel = new Label("",TextFormatLib.format_verdana_0x00FF00_14px);
         this._surplusLabel.x = 125;
         this._surplusLabel.y = 36;
         this._topUILayer.addChild(this._surplusLabel);
         var _loc6_:Label = new Label(Globalization.getString("explore.116"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc6_.x = 209;
         _loc6_.y = 14;
         this._topUILayer.addChild(_loc6_);
         this._curExpValue = new Label("",TextFormatLib.format_0xfcff00_12px);
         this._curExpValue.x = 285;
         this._curExpValue.y = 16;
         this._topUILayer.addChild(this._curExpValue);
         var _loc7_:Label = new Label(Globalization.getString("explore.117"),TextFormatLib.format_verdana_0xffed89_14px);
         _loc7_.x = 209;
         _loc7_.y = 36;
         this._topUILayer.addChild(_loc7_);
         this._curCreamValue = new Label("",TextFormatLib.format_0xfcff00_12px);
         this._curCreamValue.x = 285;
         this._curCreamValue.y = 36;
         this._topUILayer.addChild(this._curCreamValue);
         var _loc8_:ImgButton = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         _loc8_.x = 456;
         _loc8_.y = 15;
         this._topUILayer.addChild(_loc8_);
         _loc8_.addEventListener(MouseEvent.CLICK,this.onClickTopBtn);
         this._gemFuseBtn = new ImgButton(UIManager.getMultiUISkin("exchangeGemBtn"));
         this._gemFuseBtn.x = 378;
         this._gemFuseBtn.y = 15;
         this._topUILayer.addChild(this._gemFuseBtn);
         this._gemFuseBtn.addEventListener(MouseEvent.CLICK,this.onClickTopBtn);
         this._gemFuseBtn.visible = false;
         var _loc9_:Label = new Label(Globalization.getString("explore.92"),TextFormatLib.format_0x00FF00_12px);
         _loc9_.y = 60;
         _loc9_.x = 27;
         this._topUILayer.addChild(_loc9_);
         this._upgradeBtn = new Button(Globalization.getString("Gl.15"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this._upgradeBtn.x = 240;
         this._upgradeBtn.y = 60;
         this._topUILayer.addChild(this._upgradeBtn);
         this._upgradeBtn.addEventListener(MouseEvent.CLICK,this.onUpgradeHandler);
         var _loc10_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc10_.setSize(530,416);
         _loc10_.y = 86;
         this.addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("black_bg3");
         _loc11_.setSize(393,393);
         _loc11_.x = 9;
         _loc11_.y = 99;
         this.addChild(_loc11_);
         this._gridLayer = new Sprite();
         this._gridLayer.x = 15;
         this._gridLayer.y = 102;
         this.addChild(this._gridLayer);
         this._gridLayer.addEventListener(MouseEvent.CLICK,this.onGridClickHandler);
         this._gridLayer.addEventListener(MouseEvent.MOUSE_OVER,this.onGridOverHandler);
         this._gridLayer.addEventListener(MouseEvent.ROLL_OUT,this.onGridOutHandler);
         this._spaceLayer = new Sprite();
         this._spaceLayer.x = 399;
         this._spaceLayer.y = 95;
         this.addChild(this._spaceLayer);
         this._spaceLayer.addEventListener(MouseEvent.CLICK,this.onUILayerClick);
         var _loc12_:int = 0;
         while(_loc12_ < ExploreUtil.EXPLODE_SPACE_NUM)
         {
            _loc15_ = new GemExplodeSpace(_loc12_);
            _loc15_.x = 4;
            _loc15_.y = 8 + _loc12_ * 96;
            this._explodeSpaceArr.push(_loc15_);
            this._spaceLayer.addChild(_loc15_);
            _loc12_++;
         }
         var _loc13_:Point = this._gridLayer.localToGlobal(new Point(0,0));
         this._gridRect = new Rectangle(_loc13_.x,_loc13_.y,ExploreUtil.EXPLODE_SIZE * ExploreUtil.GEM_IMG_SIZE,ExploreUtil.EXPLODE_SIZE * ExploreUtil.GEM_IMG_SIZE);
      }
      
      private function onClickTopBtn(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:GemMazeHelpWin = null;
         if(ImgButton(param1.target) == this._gemFuseBtn)
         {
            _loc2_ = new ModuleParams(ModuleName.MODULE_GEM_EXCHANGE,ModuleParams.act_Open);
            _loc2_.isCenter = false;
            _loc2_.isModel = true;
            _loc2_.data = 6;
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,false));
         }
         else
         {
            _loc3_ = new GemMazeHelpWin();
            PopUpCenter.addPopUp(GemMazeHelpWin.NAME,_loc3_,true,true);
         }
      }
      
      private function startMouse() : void
      {
         Mouse.hide();
         !this._mouseTipsLayer.parent && Core.stg.addChild(this._mouseTipsLayer);
         Core.stg.addEventListener(MouseEvent.MOUSE_MOVE,this.mouseMove);
         this.mouseMove(null);
      }
      
      private function stopMouse() : void
      {
         Mouse.show();
         this._mouseTipsLayer.parent && this._mouseTipsLayer.parent.removeChild(this._mouseTipsLayer);
         Core.stg.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMove);
      }
      
      private function mouseMove(param1:Event) : void
      {
         this._mouseTipsLayer.x = Core.stg.mouseX;
         this._mouseTipsLayer.y = Core.stg.mouseY;
      }
      
      private function onUILayerClick(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         if(!_loc2_)
         {
            return;
         }
         if(this._selectSpace)
         {
            this._selectSpace.isSelect = false;
         }
         this._selectSpace = _loc2_.parent as GemExplodeSpace;
         this._selectSpace.isSelect = true;
      }
      
      private function onGridOverHandler(param1:MouseEvent) : void
      {
         if(!this._selectSpace)
         {
            return;
         }
         this.startMouse();
         if(!this.isCanSelect)
         {
            return;
         }
         var _loc2_:Icon = param1.target as Icon;
         if(!_loc2_)
         {
            return;
         }
         if(_loc2_.parent is IntegralGem)
         {
            this._selectGrid = _loc2_.parent as IntegralGem;
         }
         else
         {
            this._selectGrid = _loc2_.parent.parent.parent as IntegralGem;
         }
         this.selectGridHandler && this.selectGridHandler(this._selectSpace.space,this._selectGrid.pointX,this._selectGrid.pointY);
      }
      
      private function onGridOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Icon = param1.target as Icon;
         if(_loc2_)
         {
            return;
         }
         this.stopMouse();
         if(this._gridRect.contains(mouseX,mouseY))
         {
            return;
         }
         if(!this._selectSpace)
         {
            return;
         }
         if(!this.isCanSelect)
         {
            return;
         }
         this.updateIntegral(0,0);
         this.cancelGridHandler && this.cancelGridHandler();
      }
      
      private function onGridClickHandler(param1:MouseEvent) : void
      {
         if(!this._selectSpace)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.95"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!this._selectGrid)
         {
            return;
         }
         this.clickGridHandler && this.clickGridHandler(this._selectSpace.space,this._selectGrid.pointX,this._selectGrid.pointY);
      }
      
      private function removedHandler(param1:Event) : void
      {
         var _loc2_:Array = null;
         this.stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
         while(this._effectList.length > 0)
         {
            _loc2_ = this._effectList.shift();
            _loc2_[0].parent && _loc2_[0].parent.removeChild(_loc2_[0]);
            _loc2_[0].stop();
            _loc2_[0] = null;
            _loc2_[1].visible = true;
            _loc2_[1].play();
         }
         this.count = 0;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc2_:Array = null;
         this.count += 1;
         if(this.count >= 6)
         {
            _loc2_ = this._effectList.shift();
            _loc2_[0].parent.removeChild(_loc2_[0]);
            _loc2_[1].visible = true;
            _loc2_[1].play();
            if(this._effectList.length == 0)
            {
               this.stage.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
               removeEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
            }
            this.count = 0;
         }
      }
      
      private function onUpgradeHandler(param1:MouseEvent) : void
      {
         this.selectGridHandler && this.selectGridHandler(ExploreUtil.EXPLODE_SIZE,0,0);
         this.upgradeHandler && this.upgradeHandler();
      }
      
      public function enterSetData(param1:Object, param2:Number, param3:int, param4:Number, param5:Object, param6:Number) : void
      {
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:IntegralGem = null;
         this.updateUIData(param3,param4,param6);
         this.changeScore(String(param2),false);
         for(_loc7_ in param1)
         {
            _loc8_ = _loc7_.split(",");
            _loc9_ = this.fetchGem(_loc8_[0],_loc8_[1]);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,_loc9_,MouseEvent.MOUSE_OUT,MouseEvent.ROLL_OUT);
            _loc9_.x = _loc8_[0] * ExploreUtil.GEM_IMG_SIZE;
            _loc9_.y = _loc8_[1] * ExploreUtil.GEM_IMG_SIZE;
            _loc9_.originalY = _loc9_.y;
            _loc9_.pointX = _loc8_[0];
            _loc9_.pointY = _loc8_[1];
            if((int(_loc8_[0]) + int(_loc8_[1])) % 2 == 0)
            {
               _loc9_.setDefaultBg("gemTintBg");
            }
            else
            {
               _loc9_.setDefaultBg("gemDeepBg");
            }
            _loc9_.setGemInfo(param1[_loc7_],param5);
            this._gridLayer.addChild(_loc9_);
         }
      }
      
      public function updateUIData(param1:int, param2:Number, param3:Number) : void
      {
         if(param1 <= 0)
         {
            this._surplusLabel.text = String(0);
         }
         else
         {
            this._surplusLabel.text = String(param1);
         }
         this._curExpValue.text = String(param2);
         this._curCreamValue.text = String(param3);
      }
      
      public function fetchGem(param1:int, param2:int) : IntegralGem
      {
         var _loc3_:IntegralGem = this.gemsDic[param1 + "," + param2];
         if(_loc3_ == null)
         {
            _loc3_ = new IntegralGem();
            this.gemsDic[param1 + "," + param2] = _loc3_;
         }
         return _loc3_;
      }
      
      public function updateIntegral(param1:Number, param2:Number) : void
      {
         if(this._getIntegralTips)
         {
            this._getIntegralTips.text = StringUtil.substitute(Globalization.getString("explore.130"),param1);
            if(param2 > 0)
            {
               this._getIntegralTips.appendText("," + StringUtil.substitute(Globalization.getString("explore.131"),param2));
            }
         }
      }
      
      public function changeScore(param1:String, param2:Boolean = true) : void
      {
         var _loc4_:String = null;
         var _loc5_:UISkin = null;
         var _loc6_:MovieClip = null;
         var _loc7_:MovieClip = null;
         this._effectList = [];
         while(this.scoreSp.numChildren)
         {
            this.scoreSp.removeChildAt(0);
         }
         if(!stage)
         {
            param2 = false;
         }
         param2 && this.stage.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         param2 && addEventListener(Event.REMOVED_FROM_STAGE,this.removedHandler);
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = param1.charAt(_loc3_);
            _loc5_ = UIManager.getUISkin("num_" + _loc4_);
            _loc6_ = AssetManager.getMc("BattleValue");
            if(param2)
            {
               _loc7_ = AssetManager.getMc("MC_BattleValue");
               _loc7_.x = 15 + _loc3_ * 13;
               _loc7_.y = 4;
               _loc7_.gotoAndPlay(Math.random() * _loc7_.totalFrames >> 0);
               this.scoreSp.addChild(_loc7_);
            }
            _loc6_.x = 8 + _loc3_ * 13;
            _loc6_.y = -4;
            _loc6_.visible = !param2;
            _loc6_.num.addChild(_loc5_);
            this.scoreSp.addChild(_loc6_);
            this._effectList.push([_loc7_,_loc6_]);
            _loc3_++;
         }
      }
      
      public function setComposeBtn(param1:Boolean) : void
      {
         this._gemFuseBtn.visible = param1;
      }
      
      public function setUpgradeBtn(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = ExploreUtil.isMaxMazeLevel(param1);
         if(_loc3_)
         {
            this._upgradeBtn.setToolTip(StringUtil.substitute(Globalization.getString("explore.122")));
            ButtonBehavior.setBtnStatus(this._upgradeBtn,_loc2_);
            return;
         }
         var _loc4_:int = ExploreUtil.getUpgradeNeedLevel(param1);
         var _loc5_:int = int(MainData.getInstance().groupData.roleModle.level);
         _loc2_ = _loc5_ >= _loc4_;
         if(_loc2_)
         {
            this._upgradeBtn.unSetToolTip();
         }
         else
         {
            this._upgradeBtn.setToolTip(StringUtil.substitute(Globalization.getString("explore.121"),_loc4_));
         }
         ButtonBehavior.setBtnStatus(this._upgradeBtn,_loc2_);
      }
      
      public function updateDispelCost(param1:int) : void
      {
         var _loc2_:GemExplodeSpace = null;
         for each(_loc2_ in this._explodeSpaceArr)
         {
            _loc2_.setCostValue(param1);
         }
      }
      
      public function clearTweenGrain() : void
      {
         var _loc1_:String = null;
         var _loc2_:IntegralGem = null;
         for(_loc1_ in this.gemsDic)
         {
            _loc2_ = this.gemsDic[_loc1_];
            _loc2_.dispose();
         }
      }
   }
}

