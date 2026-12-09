package copyHookOn.view.ui
{
   import copyHookOn.event.OnHookEvent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.manager.UIManager;
   import game.modules.onhook.data.ArmyData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class CopyOnHookUI extends UISprite
   {
      
      public static const ARMY_MAX_VIEW:int = 5;
      
      public static const ITEM_MAX_VIEW:int = 4;
      
      private static const GLOW:GlowFilter = new GlowFilter(16761091,1,5,5);
      
      private var _armySprite:Sprite;
      
      private var _leftArrow:Button;
      
      private var _rightArrow:Button;
      
      private var _armyListArr:Array = [];
      
      private var _armyInfoListArr:Array = [];
      
      private var _awardSprite:Sprite;
      
      private var _bellyValue:Label;
      
      private var _experienceValue:Label;
      
      private var _expValue:Label;
      
      private var _awardItemSprite:Sprite;
      
      private var _itemScrollPane:ScrollPane;
      
      private var _itemBox:UIBox;
      
      private var _attackBtn:Button;
      
      private var _copySelPageBtn:CopyNavigate;
      
      private var _curSelArmy:Icon;
      
      private var _changeIndex:int = 5;
      
      private var _curSelArmyId:int = 0;
      
      private var _isOnHookAll:Boolean = false;
      
      private var _copyListRect:Rectangle;
      
      public var changeCopyFun:Function;
      
      public function CopyOnHookUI()
      {
         var _loc15_:ArmyUI = null;
         super();
         var _loc1_:Sprite = new Sprite();
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("areaBack");
         _loc2_.width = 523;
         _loc2_.height = 116;
         _loc1_.addChild(_loc2_);
         this._leftArrow = new Button("",null,16,UIManager.getMultiUISkin("copy_choooser_left"));
         this._leftArrow.y = 10;
         _loc1_.addChild(this._leftArrow);
         this._rightArrow = new Button("",null,16,UIManager.getMultiUISkin("copy_choooser_right"));
         this._rightArrow.x = -this._rightArrow.width + 523;
         this._rightArrow.y = 10;
         _loc1_.addChild(this._rightArrow);
         this._armySprite = new Sprite();
         this._armySprite.x = 23;
         this._armySprite.y = 7;
         _loc1_.addChild(this._armySprite);
         var _loc3_:int = 0;
         while(_loc3_ < ARMY_MAX_VIEW)
         {
            _loc15_ = new ArmyUI();
            _loc15_.x = _loc3_ * 102;
            this._armyListArr.push(_loc15_);
            _loc3_++;
         }
         this._awardSprite = new Sprite();
         this._awardSprite.x = 7;
         this._awardSprite.y = 145;
         this.addChild(this._awardSprite);
         var _loc4_:UISkin = UIManager.getUISkin("pane_bg");
         _loc4_.setSize(198,140);
         this._awardSprite.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("copyOnHook.5"),TextFormatLib.format_0xebce82_12px,null,true);
         _loc5_.y = 2;
         _loc5_.autoSize = "center";
         _loc5_.width = 198;
         this._awardSprite.addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("areaBack");
         _loc6_.width = 198;
         _loc6_.height = 24;
         _loc6_.y = 43;
         this._awardSprite.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("areaBack");
         _loc7_.width = 198;
         _loc7_.height = 24;
         _loc7_.y = 72;
         this._awardSprite.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("copyOnHook.6"),TextFormatLib.format_0xFFB932_12px,null,true);
         _loc8_.y = 45;
         _loc8_.autoSize = "center";
         _loc8_.width = 90;
         this._awardSprite.addChild(_loc8_);
         this._experienceValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,true);
         this._experienceValue.x = 80;
         this._experienceValue.y = 45;
         this._experienceValue.autoSize = "center";
         this._experienceValue.width = 90;
         this._awardSprite.addChild(this._experienceValue);
         var _loc9_:Label = new Label(Globalization.getString("copyOnHook.7"),TextFormatLib.format_0xFFB932_12px,null,true);
         _loc9_.y = 74;
         _loc9_.autoSize = "center";
         _loc9_.width = 90;
         this._awardSprite.addChild(_loc9_);
         this._expValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,true);
         this._expValue.autoSize = "center";
         this._expValue.x = 80;
         this._expValue.y = 74;
         this._expValue.width = 90;
         this._awardSprite.addChild(this._expValue);
         var _loc10_:UISkin = UIManager.getUISkin("areaBack");
         _loc10_.y = 120;
         _loc10_.setSize(523,20);
         this.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("copyOnHook.52"),TextFormatLib.format_0x00FF00_12px_s,null,true);
         _loc11_.x = 140;
         _loc11_.y = 119;
         this.addChild(_loc11_);
         this._awardItemSprite = new Sprite();
         this._awardItemSprite.x = 212;
         this._awardItemSprite.y = 145;
         this.addChild(this._awardItemSprite);
         var _loc12_:UISkin = UIManager.getUISkin("pane_bg");
         _loc12_.setSize(304,140);
         this._awardItemSprite.addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.getString("copyOnHook.8"),TextFormatLib.format_0xebce82_12px,null,true);
         _loc13_.y = 2;
         _loc13_.autoSize = "center";
         _loc13_.width = 304;
         this._awardItemSprite.addChild(_loc13_);
         this._itemScrollPane = new ScrollPane(290,108);
         this._itemScrollPane.x = 10;
         this._itemScrollPane.y = 28;
         this._awardItemSprite.addChild(this._itemScrollPane);
         this._itemBox = new UIBox();
         this._itemBox.type = UIBox.STYLE_RECTANGLE_FIXWIDTH;
         this._itemBox.lineMaxChildrenNumber = 2;
         this._itemBox.rowSpace = 4;
         this._itemBox.lineSpace = 4;
         this._itemBox.fixWidth = 142;
         this._itemScrollPane.addToPane(this._itemBox);
         var _loc14_:Label = new Label(Globalization.getString("copyOnHook.51"),TextFormatLib.format_0xFFB932_12px,null,true);
         _loc14_.x = 8;
         _loc14_.y = 295;
         this.addChild(_loc14_);
         this._attackBtn = new Button(Globalization.getString("copy.19"),null,80);
         this._attackBtn.x = 415;
         this._attackBtn.y = 290;
         this.addChild(this._attackBtn);
         this._copySelPageBtn = new CopyNavigate();
         this._copySelPageBtn.x = 206;
         this._copySelPageBtn.y = 290;
         this.addChild(this._copySelPageBtn);
         this.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this._copyListRect = new Rectangle(0,0,120,150);
         this._copySelPageBtn.copyChangeFun = this.selCopyHandler;
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:Point = null;
         var _loc2_:Object = param1.target;
         switch(_loc2_)
         {
            case this._leftArrow:
               --this._changeIndex;
               this.setArrow(this._armyInfoListArr);
               this.refreshArmyData(this._armyInfoListArr);
               this.changeSelArmy();
               break;
            case this._rightArrow:
               this._changeIndex += 1;
               this.setArrow(this._armyInfoListArr);
               this.refreshArmyData(this._armyInfoListArr);
               this.changeSelArmy();
               break;
            case this._attackBtn:
               this.dispatchEvent(new OnHookEvent(OnHookEvent.CONTINUE_ATTACK,this._curSelArmyId));
               break;
            default:
               _loc3_ = this._copySelPageBtn.copyListSelect.localToGlobal(new Point(0,0));
               this._copyListRect.x = _loc3_.x;
               this._copyListRect.y = _loc3_.y;
               if(!this._copyListRect.contains(stage.mouseX,stage.mouseY))
               {
                  if(this._copySelPageBtn.copyListSelect.visible)
                  {
                     this._copySelPageBtn.copyListSelect.visible = false;
                  }
               }
         }
      }
      
      private function setArrow(param1:Array) : void
      {
         var _loc2_:int = int(param1.length);
         if(_loc2_ <= ARMY_MAX_VIEW)
         {
            this._leftArrow.mouseEnabled = false;
            this._rightArrow.mouseEnabled = false;
            this._leftArrow.filters = [FilterLib.enbaleFilter];
            this._rightArrow.filters = [FilterLib.enbaleFilter];
            return;
         }
         this._leftArrow.mouseEnabled = true;
         this._rightArrow.mouseEnabled = true;
         this._leftArrow.filters = this._rightArrow.filters = [];
         if(this._changeIndex <= 5)
         {
            this._leftArrow.mouseEnabled = false;
            this._leftArrow.filters = [FilterLib.enbaleFilter];
         }
         if(this._changeIndex >= _loc2_)
         {
            this._rightArrow.mouseEnabled = false;
            this._rightArrow.filters = [FilterLib.enbaleFilter];
         }
      }
      
      private function refreshArmyData(param1:Array) : void
      {
         var _loc5_:ArmyData = null;
         var _loc6_:int = 0;
         var _loc2_:int = this._changeIndex - ARMY_MAX_VIEW;
         var _loc3_:int = param1.length >= ARMY_MAX_VIEW ? this._changeIndex : int(param1.length);
         var _loc4_:int = int(param1.length);
         while(this._armySprite.numChildren)
         {
            this._armySprite.removeChildAt(0);
         }
         if(param1 != null && param1.length != 0)
         {
            _loc6_ = _loc2_;
            while(_loc6_ < _loc3_)
            {
               _loc5_ = param1[_loc6_];
               if(_loc5_ != null)
               {
                  this._armyListArr[_loc6_ - _loc2_].armyId = _loc5_.armyId;
                  this._armyListArr[_loc6_ - _loc2_].armyIcon.setData(_loc5_.armyIcon);
                  this._armyListArr[_loc6_ - _loc2_].armyLevel.text = "Lv." + _loc5_.armyLevel;
                  this._armyListArr[_loc6_ - _loc2_].armyName.text = _loc5_.armyName;
                  this._armyListArr[_loc6_ - _loc2_].setArmyPlan(_loc5_.defeatPlan);
                  this._armySprite.addChild(this._armyListArr[_loc6_ - _loc2_]);
                  this._armyListArr[_loc6_ - _loc2_].armyIcon.addEventListener(MouseEvent.CLICK,this.selectArmyHandler);
                  this._armyListArr[_loc6_ - _loc2_].filters = [];
                  this._armyListArr[_loc6_ - _loc2_].isAttack = true;
                  this._armyListArr[_loc6_ - _loc2_].armyIcon.unSetToolTip();
               }
               if(!this._isOnHookAll)
               {
                  if(this._armyListArr[_loc6_ - _loc2_].armyId == param1[_loc4_ - 1].armyId)
                  {
                     this._armyListArr[_loc6_ - _loc2_].filters = [FilterLib.enbaleFilter];
                     this._armyListArr[_loc6_ - _loc2_].isAttack = false;
                     this._armyListArr[_loc6_ - _loc2_].armyIcon.setToolTip(Globalization.getString("copyOnHook.29"),UISprite.CENTER_BOTTOM);
                  }
               }
               _loc6_++;
            }
         }
      }
      
      private function selCopyHandler(param1:int) : void
      {
         this.changeCopyFun && this.changeCopyFun(param1);
      }
      
      private function selCurArmy(param1:Icon) : void
      {
         if(this._curSelArmy != null)
         {
            (this._curSelArmy.parent as ArmyUI).armyIconBg.filters = [];
         }
         if(param1 != null)
         {
            this._curSelArmy = param1;
            (this._curSelArmy.parent as ArmyUI).armyIconBg.filters = [GLOW];
            if((this._curSelArmy.parent as ArmyUI).isAttack)
            {
               this._attackBtn.filters = [];
               this._attackBtn.mouseEnabled = true;
            }
            else
            {
               this._attackBtn.filters = [FilterLib.enbaleFilter];
               this._attackBtn.mouseEnabled = false;
            }
         }
      }
      
      private function selectArmyHandler(param1:MouseEvent) : void
      {
         this.selCurArmy(param1.target as Icon);
         var _loc2_:ArmyUI = this._curSelArmy.parent as ArmyUI;
         var _loc3_:int = _loc2_.armyId;
         this._curSelArmyId = _loc3_;
         this.dispatchEvent(new OnHookEvent(OnHookEvent.SELECT_ARMY,_loc3_));
      }
      
      private function changeSelArmy() : void
      {
         var _loc1_:ArmyUI = null;
         for each(_loc1_ in this._armyListArr)
         {
            if(_loc1_.armyId == this._curSelArmyId)
            {
               this.selCurArmy(_loc1_.armyIcon);
               return;
            }
         }
         this.selCurArmy(null);
      }
      
      public function setOnHookInfo(param1:Array, param2:Boolean, param3:int) : void
      {
         var _loc4_:ArmyData = null;
         var _loc5_:ArmyData = null;
         var _loc6_:int = 0;
         this._changeIndex = ARMY_MAX_VIEW;
         this._armyInfoListArr = param1;
         this._isOnHookAll = param2;
         for each(_loc5_ in param1)
         {
            if(_loc5_.armyId == param3)
            {
               _loc4_ = _loc5_;
               _loc6_ = param1.indexOf(_loc5_);
               if(_loc6_ >= ARMY_MAX_VIEW)
               {
                  this._changeIndex = _loc6_ + 1;
               }
               break;
            }
         }
         this.setArrow(param1);
         this.refreshArmyData(param1);
         if(_loc4_)
         {
            this.setArmyAwardInfo(_loc4_);
            this._curSelArmyId = param3;
            this.changeSelArmy();
         }
         else
         {
            this.setArmyAwardInfo(param1[0]);
            this.selCurArmy(this._armyListArr[0].armyIcon);
            this._curSelArmyId = this._armyListArr[0].armyId;
         }
      }
      
      public function setArmyAwardInfo(param1:ArmyData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:AwardItemUI = null;
         this._itemBox.dispose();
         if(param1 != null)
         {
            this._copySelPageBtn.setCopyData(param1.copyId);
            this._experienceValue.text = param1.rewardExperience.toString();
            this._expValue.text = param1.rewardExp.toString();
            if(param1.itemId != null && param1.itemId.length != 0)
            {
               _loc2_ = int(param1.itemId.length);
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  _loc4_ = new AwardItemUI();
                  if(param1.itemDropDesc[_loc3_] != "" && param1.itemDropDesc[_loc3_] != null)
                  {
                     _loc4_.itemDropDesc.text = param1.itemDropDesc[_loc3_];
                  }
                  _loc4_.setItemShow(param1.itemId[_loc3_]);
                  this._itemBox.addChild(_loc4_);
                  _loc3_++;
               }
               this._itemBox.refresh();
            }
         }
      }
   }
}

