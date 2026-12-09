package blacksmith.ui.treasureRefresh
{
   import blacksmith.mc.TreasurePropertyMC;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TreasurePropertyComponet extends Sprite
   {
      
      public static const MAX_PROPERTY_NUM:int = 8;
      
      public static const BG_WIDTH:int = 250;
      
      public static const BG_WIDTH2:int = 295;
      
      public static const BG_HEIGHT:int = 258;
      
      private var _smithTreasureSlot:Slot;
      
      private var _treasureName:Label;
      
      private var _propertyLabel:Label;
      
      private var _allSelectBox:CheckBox;
      
      private var _allReplaceBtn:Button;
      
      private var _propertyMcArr:Array = [];
      
      private var _selectLayerArr:Array = [];
      
      public var changePropertyFun:Function;
      
      public var replaceFun:Function;
      
      public function TreasurePropertyComponet(param1:Boolean = true)
      {
         var _loc4_:UISkin = null;
         var _loc5_:Label = null;
         var _loc6_:TreasurePropertyMC = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("board_bg");
         _loc2_.setSize(BG_WIDTH2,BG_HEIGHT);
         this.addChild(_loc2_);
         this._smithTreasureSlot = new Slot(UIManager.getUISkin("treasure1Slot"));
         this._smithTreasureSlot.x = 70;
         this._smithTreasureSlot.y = 8;
         this.addChild(this._smithTreasureSlot);
         this._treasureName = new Label("",TextFormatLib.format_0xffb932_12px);
         this._treasureName.x = 124;
         this._treasureName.y = 22;
         this.addChild(this._treasureName);
         if(param1)
         {
            _loc4_ = UIManager.getUISkin("level_bg2");
            _loc4_.setSize(132,18);
            _loc4_.x = 6;
            _loc4_.y = 65;
            this.addChild(_loc4_);
            _loc5_ = new Label(Globalization.getString("treasureSmith.25"),TextFormatLib.format_0xFFB932_12px);
            _loc5_.x = 11;
            _loc5_.y = 64;
            this.addChild(_loc5_);
            this._propertyLabel = new Label("",TextFormatLib.format_0xFFF5CE_12px_leading2);
            this._propertyLabel.x = 106;
            this._propertyLabel.y = 64;
            this.addChild(this._propertyLabel);
            this._allSelectBox = new CheckBox(Globalization.getString("treasureSmith.26"),TextFormatLib.format_0xFFB932_12px);
            this._allSelectBox.x = 230;
            this._allSelectBox.y = 65;
            this.addChild(this._allSelectBox);
            this._allSelectBox.addEventListener(MouseEvent.CLICK,this.onSelectAllHandler);
         }
         else
         {
            this._allReplaceBtn = new Button(Globalization.getString("treasureSmith.27"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
            this._allReplaceBtn.x = 222;
            this._allReplaceBtn.y = 65;
            this.addChild(this._allReplaceBtn);
            this._allReplaceBtn.visible = false;
            this._allReplaceBtn.addEventListener(MouseEvent.CLICK,this.onReplaceAllHandler);
         }
         var _loc3_:int = 0;
         while(_loc3_ < MAX_PROPERTY_NUM)
         {
            _loc6_ = new TreasurePropertyMC(_loc3_ + 1,param1);
            _loc6_.x = 7;
            _loc6_.y = 90 + _loc3_ * 20;
            this._propertyMcArr.push(_loc6_);
            _loc6_.propertyCheckBox && _loc6_.propertyCheckBox.addEventListener(MouseEvent.CLICK,this.onChangeLayer);
            _loc6_.replaceBtn && _loc6_.replaceBtn.addEventListener(MouseEvent.CLICK,this.onReplaceHandler);
            _loc3_++;
         }
      }
      
      private function onReplaceAllHandler(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc2_:TreasureItem = TreasureItem(SlotItem(this._smithTreasureSlot.slotItem).item);
         var _loc3_:Object = _loc2_.seal;
         var _loc5_:Array = _loc2_.needReplaceLayers.slice().sort();
         var _loc6_:int = 1;
         while(_loc6_ < _loc5_[_loc5_.length - 1])
         {
            if(!(Boolean(_loc3_) && _loc3_.hasOwnProperty(_loc6_)))
            {
               _loc4_ = false;
               break;
            }
            _loc4_ = true;
            _loc6_++;
         }
         if(_loc5_.length == 1 && _loc5_[0] == 1)
         {
            _loc4_ = true;
         }
         if(_loc4_)
         {
            this.replaceFun && this.replaceFun(0);
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("finestrength.20"),_loc5_[_loc5_.length - 1] - 1),
            "textFormat":TextFormatLib.format_0xFF0000_14px
         });
      }
      
      private function onReplaceHandler(param1:MouseEvent) : void
      {
         var _loc2_:TreasurePropertyMC = param1.target.parent as TreasurePropertyMC;
         var _loc3_:Object = TreasureItem(SlotItem(this._smithTreasureSlot.slotItem).item).seal;
         if(_loc2_.propertyLayer == 1)
         {
            this.replaceFun && this.replaceFun((param1.target.parent as TreasurePropertyMC).propertyLayer);
         }
         else
         {
            if(!(Boolean(_loc3_) && _loc3_.hasOwnProperty(_loc2_.propertyLayer - 1)))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute("属性替换失败，需要前{0}层都存在洗练属性之后才能替换。",_loc2_.propertyLayer - 1),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            this.replaceFun && this.replaceFun((param1.target.parent as TreasurePropertyMC).propertyLayer);
         }
      }
      
      private function onChangeLayer(param1:MouseEvent) : void
      {
         this.changePropertyFun && this.changePropertyFun();
      }
      
      private function onSelectAllHandler(param1:MouseEvent) : void
      {
         var _loc3_:TreasurePropertyMC = null;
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
         var _loc1_:TreasurePropertyMC = null;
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
      
      private function showPropertyMc(param1:TreasureItem, param2:Boolean) : void
      {
         var propertyMc:TreasurePropertyMC = null;
         var sealId:int = 0;
         var maxStar:int = 0;
         var propertyName:String = null;
         var starNum:int = 0;
         var bindHeroId:int = 0;
         var cacheXml:XMLList = null;
         var affix:IAffix = null;
         var reinforceLv:int = 0;
         var reinforceLvStr:String = null;
         var item:TreasureItem = param1;
         var isShowNew:Boolean = param2;
         var itemTemp:Template_Treasure = item.template as Template_Treasure;
         var maxLayer:int = int(itemTemp.max_sealLayer);
         var openSealNum:int = int(item.openSealNum);
         var sealProperty:Object = item.seal;
         var sealReplaceProperty:Object = item.seal_general_fixed;
         var i:int = 0;
         while(i < MAX_PROPERTY_NUM)
         {
            sealId = 0;
            propertyMc = this._propertyMcArr[i];
            if(i < maxLayer)
            {
               this.addChild(propertyMc);
               if(i < openSealNum)
               {
                  maxStar = int(itemTemp.layerStarMax[i]);
                  if(Boolean(isShowNew) && Boolean(sealReplaceProperty) && sealReplaceProperty.hasOwnProperty(i + 1))
                  {
                     sealId = int(sealReplaceProperty[i + 1]);
                     if(propertyMc.replaceBtn)
                     {
                        propertyMc.replaceBtn.visible = true;
                     }
                  }
                  else if(Boolean(sealProperty) && sealProperty.hasOwnProperty(i + 1))
                  {
                     sealId = int(sealProperty[i + 1]);
                     if(propertyMc.replaceBtn)
                     {
                        propertyMc.replaceBtn.visible = false;
                     }
                  }
                  if(sealId != 0)
                  {
                     propertyName = "";
                     cacheXml = XmlManager.getXml("cachet").cachet.(@id == sealId);
                     affix = item.getSealPropertyByXml(cacheXml);
                     if(affix)
                     {
                        bindHeroId = int(cacheXml.@bindHero);
                        if(bindHeroId != 0)
                        {
                           propertyName += HeroDataUtil.indexHeroNameBytid(bindHeroId);
                        }
                        propertyName = affix.print();
                     }
                     else
                     {
                        propertyName = StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(cacheXml.@noun_addRate) / 100));
                     }
                     starNum = int(cacheXml.@star_lv);
                     propertyMc.showProperty(0,propertyName,starNum,maxStar,true);
                  }
                  else if(propertyMc.propertyLayer == 1)
                  {
                     propertyMc.showProperty(1,"",0,maxStar,true);
                  }
                  else if(Boolean(sealProperty) && sealProperty.hasOwnProperty(propertyMc.propertyLayer - 1))
                  {
                     propertyMc.showProperty(1,"",0,maxStar,true);
                  }
                  else
                  {
                     propertyMc.showProperty(1,"",0,maxStar,false);
                  }
               }
               else
               {
                  reinforceLv = int(itemTemp.openSealNeedReinforce_lv[i]);
                  reinforceLvStr = StringUtil.substitute(Globalization.getString("treasureSmith.57"),reinforceLv);
                  propertyMc.showProperty(2,reinforceLvStr);
               }
            }
            else
            {
               propertyMc.parent && propertyMc.parent.removeChild(propertyMc);
            }
            i++;
         }
      }
      
      private function updateLayerProperty(param1:TreasureItem, param2:int, param3:Boolean = true) : void
      {
         var propertyName:String = null;
         var starNum:int = 0;
         var bindHeroId:int = 0;
         var cacheXml:XMLList = null;
         var affix:IAffix = null;
         var item:TreasureItem = param1;
         var layer:int = param2;
         var isOriginal:Boolean = param3;
         var itemTemp:Template_Treasure = item.template as Template_Treasure;
         var property:Object = isOriginal ? item.seal : item.seal_general_fixed;
         var sealId:int = int(property[layer]);
         var maxStar:int = int(itemTemp.layerStarMax[layer - 1]);
         var propertyMc:TreasurePropertyMC = this._propertyMcArr[layer - 1];
         if(sealId != 0)
         {
            propertyName = "";
            cacheXml = XmlManager.getXml("cachet").cachet.(@id == sealId);
            affix = item.getSealPropertyByXml(cacheXml);
            if(affix)
            {
               bindHeroId = int(cacheXml.@bindHero);
               if(bindHeroId != 0)
               {
                  propertyName += HeroDataUtil.indexHeroNameBytid(bindHeroId);
               }
               propertyName = affix.print();
            }
            else
            {
               propertyName = StringUtil.substitute(Globalization.getString("infoMc.65"),Math.floor(int(cacheXml.@noun_addRate) / 100));
            }
            starNum = int(cacheXml.@star_lv);
            propertyMc.showProperty(0,propertyName,starNum,maxStar,true);
         }
      }
      
      public function setPropertyData(param1:TreasureItem, param2:int) : void
      {
         var _loc6_:TreasurePropertyMC = null;
         var _loc8_:int = 0;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:Template_Treasure = param1.template as Template_Treasure;
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.item = param1;
         this._smithTreasureSlot.setItem(_loc4_);
         this._treasureName.htmlText = StringUtil.substitute("{0} <font color=\'#00ff00\'>+{1}</font>",param1.name,param1.reinforce_level);
         var _loc5_:int = int(_loc3_.max_sealLayer);
         if(this._propertyLabel)
         {
            this._propertyLabel.text = StringUtil.substitute("{0}/{1}",param1.openSealNum,_loc5_);
         }
         var _loc7_:int = 0;
         if(param2 == 1)
         {
            this.showPropertyMc(param1,false);
         }
         else if(param2 == 2)
         {
            _loc8_ = int(param1.needRepalceNum);
            this._allReplaceBtn.visible = _loc8_ <= 0 ? false : true;
            this.showPropertyMc(param1,true);
         }
      }
      
      public function isProterty(param1:TreasureItem, param2:Array) : Boolean
      {
         var property:Object = null;
         var layer:int = 0;
         var starNum:int = 0;
         var sealId:int = 0;
         var maxStar:int = 0;
         var cacheXml:XMLList = null;
         var propertyMc:TreasurePropertyMC = null;
         var item:TreasureItem = param1;
         var layerArr:Array = param2;
         var isALL:Boolean = false;
         var itemTemp:Template_Treasure = item.template as Template_Treasure;
         property = item.seal_general_fixed;
         for each(layer in layerArr)
         {
            property = item.seal_general_fixed;
            sealId = int(property[layer]);
            maxStar = int(itemTemp.layerStarMax[layer - 1]);
            cacheXml = XmlManager.getXml("cachet").cachet.(@id == sealId);
            starNum = int(cacheXml.@star_lv);
            if(starNum >= maxStar)
            {
               propertyMc = this._propertyMcArr[layer - 1];
               if(Boolean(property) && property.hasOwnProperty(layer))
               {
                  if(propertyMc.replaceBtn.visible)
                  {
                     isALL = true;
                     break;
                  }
               }
            }
         }
         return isALL;
      }
      
      public function updateLayerBySmith(param1:TreasureItem, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:TreasurePropertyMC = null;
         if(param1 == null)
         {
            return;
         }
         if(param2 == null)
         {
            return;
         }
         this._allReplaceBtn.visible = true;
         var _loc3_:Object = param1.seal_general_fixed;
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
      
      public function updateLayerByReplace(param1:TreasureItem, param2:Array, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc6_:TreasurePropertyMC = null;
         var _loc7_:Boolean = false;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:Template_Treasure = null;
         var _loc11_:int = 0;
         var _loc12_:TreasurePropertyMC = null;
         if(param1 == null)
         {
            return;
         }
         if(this._allReplaceBtn)
         {
            this._allReplaceBtn.visible = param1.needRepalceNum > 0 ? true : false;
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
            _loc9_ = param1.seal_general_fixed;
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
               _loc10_ = param1.template as Template_Treasure;
               _loc11_ = int(_loc10_.layerStarMax[_loc4_]);
               _loc12_ = this._propertyMcArr[_loc4_];
               _loc12_.showProperty(1,"",0,_loc11_,true);
            }
         }
      }
      
      public function clearPropertyInfo() : void
      {
         this._smithTreasureSlot.clearInfo();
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
         var _loc1_:TreasurePropertyMC = null;
         this._selectLayerArr.length = 0;
         var _loc2_:int = 0;
         while(_loc2_ < MAX_PROPERTY_NUM)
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
         var _loc1_:TreasurePropertyMC = null;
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

