package formation.view.formationRefresh
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import formation.view.mc.FormationPropertyMC;
   import game.data.formation.FormationsOwnData;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FormationPropertyComponet extends Sprite
   {
      
      public static const MAX_PROPERTY_NUM:int = 9;
      
      public static const BG_WIDTH:int = 250;
      
      public static const BG_WIDTH2:int = 295;
      
      public static const BG_HEIGHT:int = 238;
      
      private var _treasureName:Label;
      
      private var _propertyLabel:Label;
      
      private var _allSelectBox:CheckBox;
      
      private var _allReplaceBtn:Button;
      
      private var _propertyMcArr:Array = [];
      
      private var _selectLayerArr:Array = [];
      
      public var changePropertyFun:Function;
      
      public var replaceFun:Function;
      
      private var openSealNum:Object;
      
      private var _curY:int = 25;
      
      public function FormationPropertyComponet(param1:Boolean = true)
      {
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         var _loc6_:FormationPropertyMC = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("board_bg");
         _loc2_.setSize(BG_WIDTH2,BG_HEIGHT);
         this.addChild(_loc2_);
         this._treasureName = new Label(Globalization.getString("formation.33"),TextFormatLib.format_0xffb932_12px);
         this._treasureName.x = 124;
         this._treasureName.y = 7;
         this.addChild(this._treasureName);
         if(param1)
         {
            _loc4_ = UIManager.getUISkin("level_bg2");
            _loc4_.setSize(132,18);
            _loc4_.x = 6;
            _loc4_.y = 65 - this._curY;
            this.addChild(_loc4_);
            _loc5_ = new Label(Globalization.getString("treasureSmith.25"),TextFormatLib.format_0xFFB932_12px);
            _loc5_.x = 11;
            _loc5_.y = 64 - this._curY;
            this.addChild(_loc5_);
            this._propertyLabel = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading2);
            this._propertyLabel.x = 106;
            this._propertyLabel.y = 64 - this._curY;
            this.addChild(this._propertyLabel);
            this._allSelectBox = new CheckBox(Globalization.getString("treasureSmith.26"),TextFormatLib.format_0xFFB932_12px);
            this._allSelectBox.x = 230;
            this._allSelectBox.y = 65 - this._curY;
            this.addChild(this._allSelectBox);
            this._allSelectBox.addEventListener(MouseEvent.CLICK,this.onSelectAllHandler);
         }
         else
         {
            this._allReplaceBtn = new Button(Globalization.getString("treasureSmith.27"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
            this._allReplaceBtn.x = 222;
            this._allReplaceBtn.y = 65 - this._curY;
            this.addChild(this._allReplaceBtn);
            this._allReplaceBtn.visible = false;
            this._allReplaceBtn.addEventListener(MouseEvent.CLICK,this.onReplaceAllHandler);
         }
         var _loc3_:int = 0;
         while(_loc3_ < MAX_PROPERTY_NUM)
         {
            _loc6_ = new FormationPropertyMC(_loc3_ + 1,param1);
            _loc6_.x = 7;
            _loc6_.y = 90 + _loc3_ * 20 - this._curY;
            this._propertyMcArr.push(_loc6_);
            _loc6_.propertyCheckBox && _loc6_.propertyCheckBox.addEventListener(MouseEvent.CLICK,this.onChangeLayer);
            _loc6_.replaceBtn && _loc6_.replaceBtn.addEventListener(MouseEvent.CLICK,this.onReplaceHandler);
            _loc3_++;
         }
      }
      
      private function onReplaceAllHandler(param1:MouseEvent) : void
      {
         this.replaceFun && this.replaceFun(0);
      }
      
      private function onReplaceHandler(param1:MouseEvent) : void
      {
         this.replaceFun && this.replaceFun((param1.target.parent as FormationPropertyMC).propertyLayer);
      }
      
      private function onChangeLayer(param1:MouseEvent) : void
      {
         this.changePropertyFun && this.changePropertyFun();
      }
      
      private function onSelectAllHandler(param1:MouseEvent) : void
      {
         var _loc3_:FormationPropertyMC = null;
         var _loc2_:int = 0;
         while(_loc2_ < MAX_PROPERTY_NUM)
         {
            _loc3_ = this._propertyMcArr[_loc2_];
            if(Boolean(_loc3_.propertyCheckBox) && _loc3_.isCanSelect)
            {
               _loc3_.propertyCheckBox.isCheck = this._allSelectBox.isCheck;
            }
            _loc2_++;
         }
         this.changePropertyFun && this.changePropertyFun();
      }
      
      private function removeAllPropertyMc() : void
      {
         var _loc1_:FormationPropertyMC = null;
         for each(_loc1_ in this._propertyMcArr)
         {
            _loc1_.parent && _loc1_.parent.removeChild(_loc1_);
            if(_loc1_.propertyCheckBox)
            {
               _loc1_.propertyCheckBox.isCheck = false;
            }
            _loc1_.isCanSelect = false;
         }
      }
      
      private function showPropertyMc(param1:FormationsOwnData, param2:Boolean) : void
      {
         var _loc7_:FormationPropertyMC = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:XML = null;
         var _loc14_:IAffix = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc3_:int = int(param1.max_layer);
         var _loc4_:int = int(param1.openSealNum);
         var _loc5_:Object = param1.seal;
         var _loc6_:Object = param1.seal_add;
         var _loc8_:int = 0;
         while(_loc8_ < MAX_PROPERTY_NUM)
         {
            _loc9_ = 0;
            _loc7_ = this._propertyMcArr[_loc8_];
            if(_loc8_ < _loc3_)
            {
               this.addChild(_loc7_);
               if(_loc8_ < _loc4_)
               {
                  _loc10_ = int(param1.layerStarMax[_loc8_]);
                  if(Boolean(param2) && Boolean(_loc6_) && _loc6_.hasOwnProperty(_loc8_ + 1))
                  {
                     _loc9_ = int(_loc6_[_loc8_ + 1]);
                     if(_loc7_.replaceBtn)
                     {
                        _loc7_.replaceBtn.visible = true;
                     }
                  }
                  else if(Boolean(_loc5_) && _loc5_.hasOwnProperty(_loc8_ + 1))
                  {
                     _loc9_ = int(_loc5_[_loc8_ + 1]);
                     if(_loc7_.replaceBtn)
                     {
                        _loc7_.replaceBtn.visible = false;
                     }
                  }
                  if(_loc9_ != 0)
                  {
                     _loc11_ = "";
                     _loc13_ = XmlManager.formationCachet[_loc9_];
                     _loc14_ = this.getSealPropertyByXml(_loc13_);
                     if(_loc14_)
                     {
                        _loc11_ = _loc14_.print();
                     }
                     _loc12_ = int(_loc13_.@stars);
                     _loc7_.showProperty(0,_loc11_,_loc12_,_loc10_,true);
                  }
                  else if(_loc7_.propertyLayer == 1)
                  {
                     _loc7_.showProperty(1,"",0,_loc10_,true);
                  }
                  else if(Boolean(_loc5_) && _loc5_.hasOwnProperty(_loc7_.propertyLayer - 1))
                  {
                     _loc7_.showProperty(1,"",0,_loc10_,true);
                  }
                  else
                  {
                     _loc7_.showProperty(1,"",0,_loc10_,false);
                  }
               }
               else
               {
                  _loc15_ = int(param1.openStep[_loc8_]);
                  _loc16_ = StringUtil.substitute(Globalization.getString("formation.38"),_loc15_);
                  _loc7_.showProperty(2,_loc16_);
               }
            }
            else
            {
               _loc7_.parent && _loc7_.parent.removeChild(_loc7_);
            }
            _loc8_++;
         }
      }
      
      public function getSealPropertyByXml(param1:XML) : IAffix
      {
         var _loc3_:Number = NaN;
         var _loc2_:int = int(param1.@affixID);
         if(_loc2_ != 0)
         {
            _loc3_ = Number(param1.@affixValue);
            return AffixManager.creatAffix(_loc2_,_loc3_);
         }
         return null;
      }
      
      private function updateLayerProperty(param1:FormationsOwnData, param2:int, param3:Boolean = true) : void
      {
         var _loc8_:String = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:XML = null;
         var _loc12_:IAffix = null;
         var _loc4_:Object = param3 ? param1.seal : param1.seal_add;
         var _loc5_:int = int(_loc4_[param2]);
         var _loc6_:int = int(param1.layerStarMax[param2 - 1]);
         var _loc7_:FormationPropertyMC = this._propertyMcArr[param2 - 1];
         if(_loc5_ != 0)
         {
            _loc8_ = "";
            _loc11_ = XmlManager.formationCachet[_loc5_];
            _loc12_ = this.getSealPropertyByXml(_loc11_);
            if(_loc12_)
            {
               _loc10_ = int(_loc11_.@bindHero);
               if(_loc10_ != 0)
               {
                  _loc8_ += HeroDataUtil.indexHeroNameBytid(_loc10_);
               }
               _loc8_ = _loc12_.print();
            }
            else
            {
               _loc8_ = StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(_loc11_.@noun_addRate) / 100));
            }
            _loc9_ = int(_loc11_.@stars);
            _loc7_.showProperty(0,_loc8_,_loc9_,_loc6_,true);
         }
      }
      
      public function setPropertyData(param1:FormationsOwnData, param2:int) : void
      {
         var _loc4_:FormationPropertyMC = null;
         var _loc3_:int = int(param1.max_layer);
         this.openSealNum = _loc3_ > param1.openSealNum ? param1.openSealNum : _loc3_;
         if(this._propertyLabel)
         {
            this._propertyLabel.text = StringUtil.substitute("{0}/{1}",this.openSealNum,_loc3_);
         }
         var _loc5_:int = 0;
         if(param2 == 1)
         {
            this.showPropertyMc(param1,false);
         }
         else if(param2 == 2)
         {
            this._allReplaceBtn.visible = Boolean(param1.needReplaceLayers.length);
            this.showPropertyMc(param1,true);
         }
      }
      
      public function updateLayerBySmith(param1:FormationsOwnData, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:FormationPropertyMC = null;
         if(param2 == null)
         {
            return;
         }
         this._allReplaceBtn.visible = true;
         var _loc3_:Object = param1.seal_add;
         for each(_loc4_ in param2)
         {
            _loc5_ = this._propertyMcArr[_loc4_ - 1];
            if(Boolean(_loc3_) && _loc3_.hasOwnProperty(_loc4_))
            {
               if(_loc5_.replaceBtn)
               {
                  _loc5_.replaceBtn.visible = true;
               }
               this.updateLayerProperty(param1,_loc4_,false);
            }
         }
      }
      
      public function updateLayerByReplace(param1:FormationsOwnData, param2:Array, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:FormationPropertyMC = null;
         var _loc7_:Boolean = false;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:int = 0;
         var _loc11_:FormationPropertyMC = null;
         if(this._allReplaceBtn)
         {
            this._allReplaceBtn.visible = Boolean(param1.needReplaceLayers.length);
         }
         var _loc4_:int = 0;
         for each(_loc5_ in param2)
         {
            _loc4_ = _loc5_ > _loc4_ ? _loc5_ : _loc4_;
            _loc6_ = this._propertyMcArr[_loc5_ - 1];
            if(_loc6_.replaceBtn)
            {
               _loc6_.replaceBtn.visible = false;
            }
            else
            {
               this.updateLayerProperty(param1,_loc5_);
            }
         }
         if(_loc4_ < param1.openSealNum)
         {
            _loc7_ = true;
            _loc8_ = param1.seal;
            _loc9_ = param1.seal_add;
            if(param3 == 1)
            {
               if(!_loc8_.hasOwnProperty(_loc4_ + 1))
               {
                  _loc7_ = false;
               }
            }
            else if(param3 == 2)
            {
               if(!_loc8_.hasOwnProperty(_loc4_ + 1) && !_loc9_.hasOwnProperty(_loc4_ + 1))
               {
                  _loc7_ = false;
               }
            }
            if(!_loc7_)
            {
               _loc10_ = int(param1.layerStarMax[_loc4_]);
               _loc11_ = this._propertyMcArr[_loc4_];
               _loc11_.showProperty(1,"",0,_loc10_,true);
            }
         }
      }
      
      public function clearPropertyInfo() : void
      {
         this._treasureName.text = "";
         if(this._propertyLabel)
         {
            this._propertyLabel.text = "";
         }
         if(this._allSelectBox)
         {
            this._allSelectBox.isCheck = false;
         }
         if(this._allReplaceBtn)
         {
            this._allReplaceBtn.visible = false;
         }
         this.removeAllPropertyMc();
      }
      
      public function get selectLayerArr() : Array
      {
         var _loc1_:FormationPropertyMC = null;
         this._selectLayerArr.length = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this.openSealNum)
         {
            _loc1_ = this._propertyMcArr[_loc2_];
            if(_loc1_.propertyCheckBox.isCheck)
            {
               this._selectLayerArr.push(_loc1_.propertyLayer);
            }
            _loc2_++;
         }
         return this._selectLayerArr;
      }
      
      public function resetLayerSelect() : void
      {
         var _loc1_:FormationPropertyMC = null;
         if(this._allSelectBox)
         {
            this._allSelectBox.isCheck = false;
         }
         for each(_loc1_ in this._propertyMcArr)
         {
            if(_loc1_.propertyCheckBox)
            {
               _loc1_.propertyCheckBox.isCheck = false;
               _loc1_.isCanSelect = false;
            }
         }
      }
   }
}

