package blacksmith.mc
{
   import flash.display.Sprite;
   import flash.events.Event;
   import game.data.group.HeroDataUtil;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.cachet.CachetPropertyManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SealTransferItemMC extends Sprite
   {
      
      private static const MAX_LAYER_NUM:int = 8;
      
      public var itemIcon:ItemIcon;
      
      private var _itemName:Label;
      
      private var _questionImg:UISkin;
      
      private var _propertySp:Sprite;
      
      private var _sealTransferLayerArr:Vector.<SealTransferLayerMC>;
      
      private var _sealReplaceLayerArr:Vector.<SealTransferLayerMC>;
      
      private var _showPropertyNum:int = 0;
      
      public function SealTransferItemMC(param1:int, param2:int, param3:int = 1)
      {
         var _loc7_:SealTransferLayerMC = null;
         var _loc8_:UISkin = null;
         super();
         this._showPropertyNum = param3;
         var _loc4_:UISkin = UIManager.getUISkin("board_bg");
         _loc4_.setSize(param1,param2);
         this.addChild(_loc4_);
         this._questionImg = UIManager.getUISkin("question_blue");
         this._questionImg.x = param1 - this._questionImg.width >> 1;
         this._questionImg.y = param2 - this._questionImg.height >> 1;
         this.addChild(this._questionImg);
         this._sealTransferLayerArr = new Vector.<SealTransferLayerMC>();
         this._propertySp = new Sprite();
         this._propertySp.x = 5;
         this._propertySp.y = 86;
         this.addChild(this._propertySp);
         this._propertySp.visible = false;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         if(param3 == 1)
         {
            this.itemIcon = new ItemIcon(UIManager.getUISkin("fu_equip"));
            this.itemIcon.x = 60;
            _loc6_ = true;
         }
         else
         {
            this.itemIcon = new ItemIcon(UIManager.getUISkin("main_equip"));
            this.itemIcon.x = param1 - this.itemIcon.width >> 1;
            this._sealReplaceLayerArr = new Vector.<SealTransferLayerMC>();
            while(_loc5_ < MAX_LAYER_NUM)
            {
               _loc7_ = new SealTransferLayerMC(_loc5_ + 1);
               this._sealReplaceLayerArr.push(_loc7_);
               _loc7_.x = 202;
               _loc7_.y = _loc5_ * 19;
               _loc5_++;
            }
            _loc8_ = UIManager.getUISkin("arrow_small");
            _loc8_.x = 180;
            _loc8_.y = 75;
            this._propertySp.addChild(_loc8_);
         }
         this.itemIcon.y = 8;
         this.addChild(this.itemIcon);
         this._itemName = new Label("",TextFormatLib.format_0xffb932_12px);
         this._itemName.x = this.itemIcon.x + this.itemIcon.width;
         this._itemName.y = 21;
         this.addChild(this._itemName);
         _loc5_ = 0;
         while(_loc5_ < MAX_LAYER_NUM)
         {
            _loc7_ = new SealTransferLayerMC(_loc5_ + 1,_loc6_);
            _loc7_.y = _loc5_ * 19;
            this._sealTransferLayerArr.push(_loc7_);
            _loc5_++;
         }
         this.itemIcon.addEventListener(ItemIcon.CLEARINFO,this.clearTransferData);
      }
      
      private function removeAllPropertyMc(param1:Vector.<SealTransferLayerMC>) : void
      {
         var _loc2_:SealTransferLayerMC = null;
         for each(_loc2_ in param1)
         {
            _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         }
      }
      
      private function showPropertyMc(param1:TreasureItem) : void
      {
         var _loc6_:SealTransferLayerMC = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:IAffix = null;
         var _loc2_:Template_Treasure = param1.template as Template_Treasure;
         var _loc3_:int = int(_loc2_.max_sealLayer);
         var _loc4_:int = int(param1.openSealNum);
         var _loc5_:Object = param1.seal;
         var _loc7_:int = 0;
         while(_loc7_ < MAX_LAYER_NUM)
         {
            _loc8_ = 0;
            _loc6_ = this._sealTransferLayerArr[_loc7_];
            if(_loc7_ < _loc3_)
            {
               this._propertySp.addChild(_loc6_);
               if(_loc7_ < _loc4_)
               {
                  _loc9_ = int(_loc2_.layerStarMax[_loc7_]);
                  if(Boolean(_loc5_) && _loc5_.hasOwnProperty(_loc7_ + 1))
                  {
                     _loc8_ = int(_loc5_[_loc7_ + 1]);
                  }
                  if(_loc8_ != 0)
                  {
                     _loc10_ = "";
                     _loc13_ = param1.getSealPropertyBySealID(_loc8_);
                     if(_loc13_)
                     {
                        _loc12_ = int(CachetPropertyManager.instance.getPropertyHeroId(_loc8_));
                        if(_loc12_ != 0)
                        {
                           _loc10_ += HeroDataUtil.indexHeroNameBytid(_loc12_);
                        }
                        _loc10_ = _loc13_.print();
                     }
                     else
                     {
                        _loc10_ = StringUtil.substitute(Globalization.getString("infoMc.65"),CachetPropertyManager.instance.getPropertyValueById(_loc8_));
                     }
                     _loc11_ = int(CachetPropertyManager.instance.getPropertyStarById(_loc8_));
                     _loc6_.showProperty(0,_loc10_,_loc11_,_loc9_,true);
                  }
                  else if(_loc6_.propertyLayer == 1)
                  {
                     _loc6_.showProperty(1,"",0,_loc9_,true);
                  }
                  else if(Boolean(_loc5_) && _loc5_.hasOwnProperty(_loc6_.propertyLayer - 1))
                  {
                     _loc6_.showProperty(1,"",0,_loc9_,true);
                  }
                  else
                  {
                     _loc6_.showProperty(1,"",0,_loc9_,false);
                  }
               }
               else
               {
                  _loc6_.showProperty(2);
               }
            }
            else
            {
               _loc6_.parent && _loc6_.parent.removeChild(_loc6_);
            }
            _loc7_++;
         }
      }
      
      private function setTransferProperty(param1:TreasureItem, param2:TreasureItem) : void
      {
         var _loc9_:SealTransferLayerMC = null;
         var _loc11_:int = 0;
         var _loc12_:IAffix = null;
         var _loc13_:int = 0;
         var _loc14_:String = null;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         if(param1 == null || param2 == null)
         {
            return;
         }
         var _loc3_:Template_Treasure = param1.template as Template_Treasure;
         var _loc4_:Object = param1.seal;
         var _loc5_:Template_Treasure = param2.template as Template_Treasure;
         var _loc6_:int = int(_loc5_.max_sealLayer);
         var _loc7_:int = int(param2.openSealNum);
         var _loc8_:Object = param2.seal;
         var _loc10_:int = 0;
         while(_loc10_ < MAX_LAYER_NUM)
         {
            _loc11_ = 0;
            _loc9_ = this._sealReplaceLayerArr[_loc10_];
            if(_loc10_ < _loc6_)
            {
               this._propertySp.addChild(_loc9_);
               _loc13_ = int(_loc5_.layerStarMax[_loc10_]);
               if(Boolean(_loc4_) && _loc4_.hasOwnProperty(_loc10_ + 1))
               {
                  _loc11_ = int(_loc4_[_loc10_ + 1]);
                  _loc12_ = param1.getSealPropertyBySealID(_loc11_);
                  _loc13_ = int(_loc3_.layerStarMax[_loc10_]);
               }
               else if(Boolean(_loc8_) && _loc8_.hasOwnProperty(_loc10_ + 1))
               {
                  _loc11_ = int(_loc8_[_loc10_ + 1]);
                  _loc12_ = param2.getSealPropertyBySealID(_loc11_);
               }
               if(_loc11_ != 0)
               {
                  _loc14_ = "";
                  if(_loc12_)
                  {
                     _loc16_ = int(CachetPropertyManager.instance.getPropertyHeroId(_loc11_));
                     if(_loc16_ != 0)
                     {
                        _loc14_ += HeroDataUtil.indexHeroNameBytid(_loc16_);
                     }
                     _loc14_ = _loc12_.print();
                  }
                  else
                  {
                     _loc14_ = StringUtil.substitute(Globalization.getString("infoMc.65"),CachetPropertyManager.instance.getPropertyValueById(_loc11_));
                  }
                  _loc15_ = int(CachetPropertyManager.instance.getPropertyStarById(_loc11_));
                  _loc9_.showProperty(0,_loc14_,_loc15_,_loc13_,true);
               }
               else if(_loc10_ < _loc7_)
               {
                  if(_loc9_.propertyLayer == 1)
                  {
                     _loc9_.showProperty(1,"",0,_loc13_,true);
                  }
                  else if(Boolean(_loc8_) && _loc8_.hasOwnProperty(_loc9_.propertyLayer - 1))
                  {
                     _loc9_.showProperty(1,"",0,_loc13_,true);
                  }
                  else
                  {
                     _loc9_.showProperty(1,"",0,_loc13_,false);
                  }
               }
               else
               {
                  _loc9_.showProperty(2);
               }
            }
            else
            {
               _loc9_.parent && _loc9_.parent.removeChild(_loc9_);
            }
            _loc10_++;
         }
      }
      
      public function setTransferItemData(param1:TreasureItem) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._propertySp.visible = true;
         this._questionImg.visible = false;
         this.itemIcon.clearInfo();
         this.itemIcon.item = param1;
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         this.itemIcon.setItem(_loc2_,false,true,true,false);
         this._itemName.htmlText = StringUtil.substitute("{0} <font color=\'#00ff00\'>+{1}</font>",param1.name,param1.reinforce_level);
         this.showPropertyMc(param1);
      }
      
      public function setTransferPropertyData(param1:TreasureItem = null, param2:TreasureItem = null) : void
      {
         this._propertySp.visible = true;
         if(Boolean(param1) && Boolean(param2))
         {
            this.setTransferProperty(param1,param2);
         }
         else
         {
            this.removeAllPropertyMc(this._sealReplaceLayerArr);
         }
      }
      
      public function clearTransferData(param1:Event = null) : void
      {
         this._propertySp.visible = false;
         this._questionImg.visible = true;
         this.itemIcon.clearInfo();
         this.itemIcon.dropItem = null;
         this.itemIcon.item = null;
         this._itemName.htmlText = "";
         this.removeAllPropertyMc(this._sealTransferLayerArr);
         this.removeAllPropertyMc(this._sealReplaceLayerArr);
         param1 && dispatchEvent(param1);
      }
   }
}

