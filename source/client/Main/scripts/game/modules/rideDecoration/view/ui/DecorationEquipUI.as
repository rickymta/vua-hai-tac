package game.modules.rideDecoration.view.ui
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import game.data.MainData;
   import game.data.rideDecoration.RideDecorationData;
   import game.data.tech.AffixType;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.view.component.DecorationEquipDropArea;
   import game.modules.rideDecoration.view.component.DragDecorationIcon;
   import game.modules.rideDecoration.view.component.EquipPositionItem;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DecorationEquipUI extends Sprite
   {
      
      private var _iconArr:Array = [];
      
      private var _equipDropArea:DecorationEquipDropArea;
      
      private var _currentPosIcon:DragDecorationIcon;
      
      private var _selectPos:DragDecorationIcon;
      
      private var _psyAttackLabel:Label;
      
      private var _psyDefendLabel:Label;
      
      private var _magicAttackLabel:Label;
      
      private var _magicDefendLabel:Label;
      
      private var _killAttackLabel:Label;
      
      private var _killDefendLabel:Label;
      
      private var _hpLabel:Label;
      
      public var strengthHandler:Function;
      
      public function DecorationEquipUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:XML = null;
         var _loc6_:Sprite = null;
         var _loc7_:UISkin = null;
         var _loc8_:Label = null;
         var _loc9_:EquipPositionItem = null;
         var _loc1_:UISkin = UIManager.getUISkin("decorationBg");
         this.addChild(_loc1_);
         this._equipDropArea = new DecorationEquipDropArea(352,251);
         this._equipDropArea.dropCallBack = this.onDropHandler;
         this._equipDropArea.dragOverCallBack = this.onDragOverHandler;
         this._equipDropArea.dragOutCallBack = this.onDragOutHandler;
         this.addChild(this._equipDropArea);
         var _loc2_:Sprite = new Sprite();
         this.addChild(_loc2_);
         var _loc3_:XML = XmlManager.getXml("HorseDecorationLevel");
         var _loc4_:int = 0;
         for each(_loc5_ in _loc3_.children())
         {
            _loc9_ = new EquipPositionItem(_loc5_);
            _loc9_.x = _loc4_ % 2 == 0 ? 0 : 272;
            _loc9_.x += 15;
            _loc9_.y = int(_loc4_ / 2) * 78;
            _loc9_.y += 15;
            this._iconArr.push(_loc9_);
            _loc2_.addChild(_loc9_);
            _loc4_++;
         }
         _loc6_ = new Sprite();
         _loc6_.y = 256;
         this.addChild(_loc6_);
         _loc7_ = UIManager.getUISkin("pane_bg");
         _loc7_.setSize(354,120);
         _loc6_.addChild(_loc7_);
         _loc8_ = new Label(Globalization.getString("decotation.1"),TextFormatLib.format_0xffb932_12px_verdana);
         _loc8_.x = 140;
         _loc8_.y = 1;
         _loc6_.addChild(_loc8_);
         this._psyAttackLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._psyAttackLabel.x = 48;
         this._psyAttackLabel.y = 27;
         _loc6_.addChild(this._psyAttackLabel);
         this._psyDefendLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._psyDefendLabel.x = 202;
         this._psyDefendLabel.y = 27;
         _loc6_.addChild(this._psyDefendLabel);
         this._killAttackLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._killAttackLabel.x = 48;
         this._killAttackLabel.y = 50;
         _loc6_.addChild(this._killAttackLabel);
         this._killDefendLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._killDefendLabel.x = 202;
         this._killDefendLabel.y = 50;
         _loc6_.addChild(this._killDefendLabel);
         this._magicAttackLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._magicAttackLabel.x = 48;
         this._magicAttackLabel.y = 72;
         _loc6_.addChild(this._magicAttackLabel);
         this._magicDefendLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._magicDefendLabel.x = 202;
         this._magicDefendLabel.y = 72;
         _loc6_.addChild(this._magicDefendLabel);
         this._hpLabel = new Label("",TextFormatLib.format_0xebce82_12px);
         this._hpLabel.x = 48;
         this._hpLabel.y = 90;
         _loc6_.addChild(this._hpLabel);
         this.initDecorationItem();
         this.updateEquipProperty();
      }
      
      private function onStrengthClick(param1:MouseEvent) : void
      {
         this.setSelect(int(param1.target.positionId));
         this.strengthHandler && this.strengthHandler(int(param1.target.positionId));
      }
      
      private function getPosIcon(param1:int) : DragDecorationIcon
      {
         var _loc2_:EquipPositionItem = null;
         for each(_loc2_ in this._iconArr)
         {
            if(_loc2_.icon.positionId == param1)
            {
               return _loc2_.icon;
            }
         }
         return null;
      }
      
      private function onDropHandler(param1:DragDecorationIcon) : void
      {
         var _loc2_:int = 0;
         var _loc3_:RideDecorationData = null;
         var _loc4_:Object = null;
         if(this._currentPosIcon)
         {
            this._currentPosIcon.filters = [];
         }
         if(param1)
         {
            _loc2_ = param1.positionId;
            _loc3_ = MainData.getInstance().rideDecorationData;
            _loc4_ = _loc3_.positionInfo;
            if(_loc4_[_loc2_].itemid == param1.id)
            {
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_EQUIP_DECORATION,{
               "pos":_loc2_,
               "id":param1.id
            });
         }
      }
      
      private function onDragOverHandler(param1:DragDecorationIcon) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            _loc2_ = param1.positionId;
            this._currentPosIcon = this.getPosIcon(_loc2_);
            this._currentPosIcon.filters = [new GlowFilter(16711680,1)];
         }
      }
      
      private function onDragOutHandler() : void
      {
         if(this._currentPosIcon)
         {
            this._currentPosIcon.filters = [];
            this._currentPosIcon = null;
         }
      }
      
      private function initDecorationItem() : void
      {
         var _loc3_:EquipPositionItem = null;
         var _loc4_:Object = null;
         var _loc5_:DecorationInfo = null;
         var _loc6_:String = null;
         var _loc1_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc2_:Object = _loc1_.positionInfo;
         for each(_loc3_ in this._iconArr)
         {
            _loc4_ = _loc2_[_loc3_.icon.positionId];
            _loc3_.levelLabel.text = StringUtil.substitute("+{0}",_loc4_.level);
            if(_loc4_.itemid == 0)
            {
               _loc3_.icon.setData(null,false,true);
               CustomToolTipManager.instance.add(_loc3_.icon);
            }
            else
            {
               _loc3_.icon.isShowAdd = true;
               CustomToolTipManager.instance.remove(_loc3_.icon);
               _loc5_ = DecorationManager.getDecorationInfoById(_loc4_.itemid);
               _loc6_ = UrlManager.getRideDecorationUrl(_loc5_.decorationIcon);
               _loc3_.icon.id = _loc4_.itemid;
               _loc3_.icon.updateBg(Slot.getQualityBorder(_loc5_.decorationQuality));
               _loc3_.icon.addEffect(_loc5_.decorationQuality);
               _loc3_.icon.setData(_loc6_,false,true);
            }
         }
      }
      
      public function updateDecorationItem(param1:int) : void
      {
         var _loc2_:EquipPositionItem = null;
         var _loc3_:DecorationInfo = null;
         var _loc4_:String = null;
         for each(_loc2_ in this._iconArr)
         {
            _loc3_ = DecorationManager.getDecorationInfoById(param1);
            if(_loc2_.icon.positionId == _loc3_.equipPosition)
            {
               _loc2_.icon.isShowAdd = true;
               _loc4_ = UrlManager.getRideDecorationUrl(_loc3_.decorationIcon);
               _loc2_.icon.id = param1;
               _loc2_.icon.updateBg(Slot.getQualityBorder(_loc3_.decorationQuality));
               _loc2_.icon.addEffect(_loc3_.decorationQuality);
               _loc2_.icon.setData(_loc4_,false,true);
               return;
            }
         }
      }
      
      public function updateDecorationLevel(param1:int) : void
      {
         var _loc2_:EquipPositionItem = null;
         var _loc3_:RideDecorationData = null;
         var _loc4_:Object = null;
         for each(_loc2_ in this._iconArr)
         {
            if(_loc2_.icon.positionId == param1)
            {
               _loc3_ = MainData.getInstance().rideDecorationData;
               _loc4_ = _loc3_.positionInfo[param1];
               _loc2_.levelLabel.text = StringUtil.substitute("+{0}",_loc4_.level);
               return;
            }
         }
      }
      
      public function updateEquipProperty() : void
      {
         var _loc1_:RideDecorationData = MainData.getInstance().rideDecorationData;
         var _loc2_:Number = _loc1_.getEquipFight(AffixType.type6) + _loc1_.getEquipSmithFight(AffixType.type6);
         var _loc3_:IAffix = AffixManager.creatAffix(AffixType.type6,_loc2_);
         this._psyAttackLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type9) + _loc1_.getEquipSmithFight(AffixType.type9);
         _loc3_ = AffixManager.creatAffix(AffixType.type9,_loc2_);
         this._psyDefendLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type9) + _loc1_.getEquipSmithFight(AffixType.type9);
         _loc3_ = AffixManager.creatAffix(AffixType.type9,_loc2_);
         this._psyDefendLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type7) + _loc1_.getEquipSmithFight(AffixType.type7);
         _loc3_ = AffixManager.creatAffix(AffixType.type7,_loc2_);
         this._killAttackLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type10) + _loc1_.getEquipSmithFight(AffixType.type10);
         _loc3_ = AffixManager.creatAffix(AffixType.type10,_loc2_);
         this._killDefendLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type8) + _loc1_.getEquipSmithFight(AffixType.type8);
         _loc3_ = AffixManager.creatAffix(AffixType.type8,_loc2_);
         this._magicAttackLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type11) + _loc1_.getEquipSmithFight(AffixType.type11);
         _loc3_ = AffixManager.creatAffix(AffixType.type11,_loc2_);
         this._magicDefendLabel.text = _loc3_.print();
         _loc2_ = _loc1_.getEquipFight(AffixType.type1) + _loc1_.getEquipSmithFight(AffixType.type1);
         _loc3_ = AffixManager.creatAffix(AffixType.type1,_loc2_);
         this._hpLabel.text = _loc3_.print();
      }
      
      public function showClickIcon(param1:Boolean) : void
      {
         var _loc2_:EquipPositionItem = null;
         for each(_loc2_ in this._iconArr)
         {
            if(param1)
            {
               _loc2_.icon.addEventListener(MouseEvent.CLICK,this.onStrengthClick);
            }
            else
            {
               _loc2_.icon.removeEventListener(MouseEvent.CLICK,this.onStrengthClick);
            }
            _loc2_.icon.buttonMode = param1;
         }
      }
      
      public function setSelect(param1:int) : void
      {
         if(this._selectPos)
         {
            this._selectPos.showSelect(false);
         }
         var _loc2_:DragDecorationIcon = this.getPosIcon(param1);
         if(_loc2_)
         {
            this._selectPos = _loc2_;
            this._selectPos.showSelect(true);
         }
      }
   }
}

