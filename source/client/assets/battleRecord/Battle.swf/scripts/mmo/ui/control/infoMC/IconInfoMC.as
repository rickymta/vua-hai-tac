package mmo.ui.control.infoMC
{
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailDataForWatch;
   import game.data.tech.AffixType;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Fish;
   import game.items.framework.items.Gem;
   import game.items.framework.items.GoodWill;
   import game.items.framework.items.Item;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.ShipEquipment;
   import game.items.framework.items.TimeLimitItem;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_CardItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_Element;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Gem;
   import game.items.framework.templates.Template_Gift;
   import game.items.framework.templates.Template_GoodWill;
   import game.items.framework.templates.Template_PartnerDress;
   import game.items.framework.templates.Template_PetEgg;
   import game.items.framework.templates.Template_RandomPacks;
   import game.items.framework.templates.Template_ShipEquipment;
   import game.items.framework.templates.Template_TimeLimit;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.store.configDatas.CurrencyType;
   import game.modules.store.configDatas.StoreItemInfo;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.stringformat.StringFormatter;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.text.RichTextArea;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class IconInfoMC extends UISprite
   {
      
      private static var _parentObj:DisplayObjectContainer;
      
      private static var _infoMC:IconInfoMC;
      
      private static var contrasts:Array;
      
      private var _bgSkin:UISkin;
      
      private var _maskSkin:UISprite;
      
      private var reinforce_levelX:Number;
      
      private var h:Number;
      
      private var w:Number;
      
      private var closeBtn:Button;
      
      private var txt_leftTime:Label;
      
      private var countTimer:CountTimer;
      
      private const FIX:int = 4;
      
      public function IconInfoMC()
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         this.w = 0;
         this.countTimer = new CountTimer();
         this.countTimer.addEventListener(CountTimer.EVENT_TIMER,this.updateCountTimer);
         this.countTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeCountTimer);
      }
      
      public static function setBase(param1:DisplayObjectContainer) : void
      {
         _parentObj = param1;
      }
      
      public static function setContent(param1:IBasicInterface, param2:game.items.framework.items.Item = null, param3:uint = 180, param4:Boolean = false) : void
      {
         if(param1 == null)
         {
            return;
         }
         contrasts && clearContrastObjects();
         _infoMC = _infoMC || new IconInfoMC();
         _infoMC.dispose();
         _infoMC.addBg();
         _infoMC.createItemIcon(_infoMC,param1.itemSmall,param1.quality,param3);
         var _loc5_:int = _infoMC.getShowObject(param1,param2);
         _infoMC.updateBG(param3,_loc5_);
         param4 && _infoMC.addCloseButton();
      }
      
      public static function setContrastObjectContent(param1:Array, param2:int = 180) : void
      {
         var _loc4_:Object = null;
         var _loc5_:game.items.framework.items.Item = null;
         var _loc6_:IBasicInterface = null;
         var _loc7_:IconInfoMC = null;
         var _loc8_:int = 0;
         contrasts && clearContrastObjects();
         contrasts = new Array();
         _infoMC && _infoMC.dispose();
         var _loc3_:int = param2;
         for each(_loc4_ in param1)
         {
            _loc5_ = _loc4_.item;
            _loc6_ = _loc4_.temp;
            _loc7_ = new IconInfoMC();
            _loc7_.addBg();
            if(_loc4_.hasOwnProperty("append") && Boolean(_loc4_.append))
            {
               param2 = _loc3_ - 40;
               if(_loc6_ is Template_Treasure)
               {
                  _loc8_ = _loc7_.getAppendObject(_loc6_,_loc5_,_loc4_);
               }
               else
               {
                  _loc8_ = _loc7_.getEquipData(_loc6_,_loc5_,_loc4_);
               }
            }
            else
            {
               param2 = _loc3_;
               _loc7_.createItemIcon(_loc7_,_loc6_.itemSmall,_loc6_.quality,param2);
               _loc8_ = _loc7_.getShowObject(_loc6_,_loc5_);
            }
            _loc4_.txt != "" && _loc7_.addItem(_loc4_.txt,param2 - 56,54,TextFormatLib.format_0xFFD800_12);
            _loc7_.updateBG(param2,_loc8_);
            if(_loc4_.hasOwnProperty("close") && Boolean(_loc4_.close))
            {
               _loc7_.addCloseButton();
            }
            contrasts.push(_loc7_);
         }
      }
      
      private static function clearContrastObjects() : void
      {
         var _loc1_:int = 0;
         while(contrasts.length)
         {
            _loc1_ = contrasts.length - 1;
            IconInfoMC(contrasts[_loc1_]).dispose();
            IconInfoMC(contrasts[_loc1_]).parent && IconInfoMC(contrasts[_loc1_]).parent.removeChild(IconInfoMC(contrasts[_loc1_]));
            contrasts.pop();
         }
         contrasts = null;
      }
      
      private static function getElementType(param1:int) : String
      {
         var _loc2_:String = "";
         switch(param1)
         {
            case 1:
               _loc2_ = Globalization.getString("infoMc.89");
               break;
            case 2:
            case 3:
            case 4:
            case 5:
               _loc2_ = Globalization.getString("infoMc.90");
               break;
            case 6:
               _loc2_ = Globalization.getString("infoMc.91");
               break;
            case 7:
            case 8:
               _loc2_ = Globalization.getString("infoMc.92");
         }
         return _loc2_;
      }
      
      private static function getCostValue(param1:int) : String
      {
         var _loc2_:String = "";
         switch(StoreItemInfo.getStoreItemInfo(param1).currencyType)
         {
            case CurrencyType.BELLY:
               _loc2_ += Globalization.beili;
               break;
            case CurrencyType.experience:
               _loc2_ += Globalization.yueli;
               break;
            case CurrencyType.FOOD:
               _loc2_ += Globalization.shiwu;
               break;
            case CurrencyType.GIFT_CASH:
               _loc2_ += Globalization.getString("prize.8");
               break;
            case CurrencyType.GOLD:
               _loc2_ += Globalization.jinbi;
               break;
            case CurrencyType.REWARD_POINT:
               _loc2_ += Globalization.getString("Gl.70");
               break;
            case CurrencyType.SPECIAL:
               _loc2_ += ItemManager.getInstance().getItemTemplate(StoreItemInfo.getStoreItemInfo(param1).itemTemplateID.toString()).name;
         }
         return _loc2_ + StoreItemInfo.getStoreItemInfo(param1).cost;
      }
      
      public static function show(param1:Point, param2:Number) : void
      {
         if(Boolean(_infoMC) && Boolean(_infoMC.parent))
         {
            hide();
         }
         _parentObj.addChild(_infoMC);
         _infoMC.setPoint(param1,param2);
      }
      
      public static function showInfoMcs(param1:Point, param2:Number = 0) : void
      {
         var _loc4_:IconInfoMC = null;
         var _loc3_:Number = 0;
         var _loc5_:Sprite = new Sprite();
         var _loc6_:int = 0;
         while(_loc6_ < contrasts.length)
         {
            _loc4_ = contrasts[_loc6_];
            _loc4_.x = _loc3_;
            _loc4_.y = 0;
            _loc4_ && _loc5_.addChild(_loc4_);
            _loc3_ += _loc4_.width;
            _loc6_++;
         }
         if(param1.x + _loc5_.width > Core.stgW)
         {
            param1.x = param1.x - _loc5_.width - param2;
         }
         if(param1.y + _loc5_.height > Core.stgH)
         {
            param1.y = param1.y - _loc5_.height + param2;
            if(param1.y < 0)
            {
               param1.y = 10;
            }
         }
         _loc5_.x = param1.x;
         _loc5_.y = param1.y;
         _parentObj.addChild(_loc5_);
      }
      
      public static function hide() : void
      {
         _infoMC && _infoMC.countTimer.stop();
         _infoMC && _infoMC.parent && _infoMC.parent.removeChild(_infoMC);
         contrasts && clearContrastObjects();
      }
      
      public function updateBG(param1:uint, param2:uint) : void
      {
         this._bgSkin.setSize(param1 > this.w ? param1 : this.w,param2);
      }
      
      public function addCloseButton() : void
      {
         this.closeBtn = new Button("",null,14,UIManager.getMultiUISkin("btn_close"));
         this.closeBtn.addEventListener(MouseEvent.CLICK,this.closeIconInfoMC);
         this.closeBtn.x = this._bgSkin.width - 16;
         mouseChildren = true;
         mouseEnabled = true;
         addChild(this.closeBtn);
      }
      
      private function closeIconInfoMC(param1:MouseEvent) : void
      {
         this.closeBtn.removeEventListener(MouseEvent.CLICK,this.closeIconInfoMC);
         mouseChildren = false;
         mouseEnabled = false;
         IconInfoMC.hide();
      }
      
      public function addBg() : void
      {
         this._bgSkin = UIManager.getUISkin("info_bg");
         addChild(this._bgSkin);
      }
      
      public function createItemIcon(param1:IconInfoMC, param2:String, param3:int, param4:int) : void
      {
         param4 = param4 > this.w ? param4 : int(this.w);
         var _loc5_:UISkin = UIManager.getUISkin("slot_bg");
         _loc5_.x = param4 - 54;
         _loc5_.y = 6;
         addChild(_loc5_);
         _loc5_ = Slot.getQualityBorder(param3);
         _loc5_.x = param4 - 54;
         _loc5_.y = 6;
         addChild(_loc5_);
         var _loc6_:Icon = new Icon();
         _loc6_.setMask(48,48);
         _loc6_.x = param4 - 54;
         _loc6_.y = 6;
         addChild(_loc6_);
         _loc6_.setData(UrlManager.getItemImgUrl(param2));
         _loc5_ = UIManager.getUISkin("slot_mask");
         _loc5_.x = param4 - 54;
         _loc5_.y = 6;
         addChild(_loc5_);
      }
      
      private function getEquipData(param1:IBasicInterface, param2:game.items.framework.items.Item, param3:Object) : int
      {
         this.w = 0;
         this.h = 30;
         if(param1 is Template_Equipment)
         {
            if(param3.hasArr)
            {
               this.showEquipAppend(Template_Equipment(param1),param2,param3.hasArr);
            }
            else
            {
               this.showEquipAppend(Template_Equipment(param1),param2,[{
                  "id":String(param1.id),
                  "lv":Template_Equipment(param1).lvLimit
               }]);
            }
         }
         this.h += 5;
         return this.h;
      }
      
      private function getAppendObject(param1:IBasicInterface, param2:game.items.framework.items.Item, param3:Object) : int
      {
         this.w = 0;
         this.h = 30;
         if(param1 is Template_Treasure)
         {
            if(param3.hasArr)
            {
               this.showTreasureAppend(Template_Treasure(param1),param2,param3.hasArr);
            }
            else
            {
               this.showTreasureAppend(Template_Treasure(param1),param2,[String(param1.id)]);
            }
         }
         this.h += 5;
         return this.h;
      }
      
      public function getShowObject(param1:IBasicInterface, param2:game.items.framework.items.Item) : int
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         this.w = 0;
         this.h = 30;
         this.reinforce_levelX = this.addItem(param1.name,5,5,TextFormatLib.format_0xFFB932_14px,ItemQualityInfo.getQualityColor(param1.quality),false).width + 6;
         if(!param1.sellable || param1 is Template_Equipment)
         {
            _loc3_ = 5;
            if(!param1.sellable)
            {
               _loc3_ += this.addItem(Globalization.getString("infoMc.5"),_loc3_,this.h,TextFormatLib.format_0xFF0000_12px).textWidth + 5;
            }
         }
         if(param1 is Template_Equipment)
         {
            this.showEquipment(Template_Equipment(param1),param2);
         }
         else if(param1 is Template_Gem)
         {
            this.showGem(Template_Gem(param1),param2);
         }
         else if(param1 is Template_ShipEquipment)
         {
            this.showShipEquipment(Template_ShipEquipment(param1),param2);
         }
         else if(param1 is Template_Gift)
         {
            this.h += 20;
            this.showGift(Template_Gift(param1),param2);
         }
         else if(param1 is Template_DirectUse)
         {
            this.h += 20;
            this.showDirectUseItem(Template_DirectUse(param1),param2);
         }
         else if(param1 is Template_RandomPacks)
         {
            this.h += 20;
            this.showRandomPacks(Template_RandomPacks(param1),param2);
         }
         else if(param1 is Template_DevilFruit)
         {
            this.h += 20;
            this.showDevilFruit(Template_DevilFruit(param1),param2);
         }
         else if(param1 is Template_GoodWill)
         {
            this.h += 20;
            this.showGoodWill(Template_GoodWill(param1),param2);
         }
         else if(param1 is Template_Fish)
         {
            this.showFish(Template_Fish(param1),param2);
         }
         else if(param1 is Template_Dress)
         {
            this.showDress(Template_Dress(param1),param2);
         }
         else if(param1 is Template_Treasure)
         {
            this.showTreasure(Template_Treasure(param1),param2);
         }
         else if(param1 is Template_CardItem)
         {
            this.showCardItem(Template_CardItem(param1),param2);
         }
         else if(param1 is Template_Element)
         {
            this.showElement(Template_Element(param1),param2);
         }
         else if(param1 is Template_PartnerDress)
         {
            this.showPartnerDress(Template_PartnerDress(param1),param2);
         }
         else
         {
            this.h += 20;
            this.addQualityInfo(param1.quality);
            if(param1 is Template_PetEgg && Template_PetEgg(param1).lvLimit > 1)
            {
               this.addItem(Globalization.getString("infoMc.23"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
               _loc4_ = StringUtil.substitute(Globalization.getString("infoMc.24"),Template_PetEgg(param1).lvLimit);
               this.h += this.addItem(_loc4_,50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            }
            this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
         }
         if(param1.sellable)
         {
            _loc5_ = param2 ? param2.sellNum : param1.sellNum;
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.7"),_loc5_),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         }
         if(Boolean(param2) && MainData.getInstance().bagData.available)
         {
            _loc6_ = 0;
            _loc7_ = MainData.getInstance().bagData.temBag.getItemGid(param2);
            if(_loc7_ > 0)
            {
               _loc6_ = param2.item_time + MainData.getInstance().bagData.tmp_bag_expire_time - int(TimeManager.getInstance().getTime() / 1000);
               if(param2.template is Template_TimeLimit && !TimeLimitItem(param2).isDeadLine)
               {
                  _loc8_ = (TimeLimitItem(param2).deadlineTime - TimeManager.getInstance().getTime()) / 1000;
                  _loc6_ = _loc6_ - _loc8_ > 0 ? _loc8_ : _loc6_;
               }
            }
            else if(param2.template is Template_TimeLimit && !TimeLimitItem(param2).isDeadLine)
            {
               _loc6_ = (TimeLimitItem(param2).deadlineTime - TimeManager.getInstance().getTime()) / 1000;
            }
            if(_loc6_ > 0)
            {
               this.txt_leftTime = this.txt_leftTime || new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
               this.txt_leftTime.x = 5;
               this.txt_leftTime.y = this.h;
               addChild(this.txt_leftTime);
               this.countTimer.start(_loc6_);
               this.h += this.txt_leftTime.textHeight + 5;
            }
         }
         this.h += 5;
         return this.h;
      }
      
      private function showCardItem(param1:Template_CardItem, param2:game.items.framework.items.Item) : void
      {
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(param1.cardType,50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 10;
      }
      
      private function showGoodWill(param1:Template_GoodWill, param2:game.items.framework.items.Item) : void
      {
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(GoodWill.getGiftTypeNameBytype(param1.gift_type),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 10;
      }
      
      private function completeCountTimer(param1:Event) : void
      {
         this.txt_leftTime && removeChild(this.txt_leftTime);
      }
      
      private function updateCountTimer(param1:Event) : void
      {
         this.txt_leftTime.text = StringUtil.substitute(Globalization.getString("infoMc.8"),this.countTimer.nextTimeFormat);
      }
      
      private function addQualityInfo(param1:int) : void
      {
         this.addItem(Globalization.getString("infoMc.2"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.3"),param1),50,this.h,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(param1)).textHeight + 5;
      }
      
      private function showPartnerDress(param1:Template_PartnerDress, param2:game.items.framework.items.Item) : void
      {
         var _loc4_:int = 0;
         var _loc27_:UISkin = null;
         var _loc28_:Array = null;
         var _loc29_:Array = null;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:int = 0;
         var _loc37_:String = null;
         var _loc38_:Number = NaN;
         var _loc39_:RichTextArea = null;
         if(Boolean(param2) && PartnerDress(param2).reinforce_level > 0)
         {
            this.addItem("+" + PartnerDress(param2).reinforce_level,this.reinforce_levelX,5,TextFormatLib.red_14px);
         }
         this.h += 20;
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         if(param1.is_special == 0)
         {
            this.h += this.addItem(Globalization.getString("Strengthen.176"),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         }
         else
         {
            this.h += this.addItem(Globalization.getString("Strengthen.177"),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         }
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.40"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         var _loc3_:int = param1.dressHero;
         if(param1.is_special == 0)
         {
            this.h += this.addItem(Globalization.getString("Globalization.159"),76,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         }
         else
         {
            this.h += this.addItem(PartnerDress.getPartnerDressShowInfo(param1.dressHero),76,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         }
         if(param2 == null)
         {
            _loc4_ = 0;
         }
         else
         {
            _loc4_ = PartnerDress(param2).reinforce_level;
         }
         var _loc5_:Array = param1.improveProperty.split(",");
         var _loc6_:Array = param1.grownUp.split(",");
         _loc3_ = int(_loc5_.length);
         var _loc7_:String = "";
         var _loc8_:String = "";
         var _loc9_:String = "";
         var _loc10_:Boolean = false;
         var _loc11_:String = "";
         var _loc12_:String = "";
         var _loc13_:String = "";
         var _loc14_:String = "";
         var _loc15_:String = "";
         var _loc16_:String = "";
         var _loc17_:String = "";
         var _loc18_:Boolean = false;
         var _loc19_:String = "";
         var _loc20_:String = "";
         var _loc21_:String = "";
         var _loc22_:String = "";
         var _loc23_:String = "";
         var _loc24_:String = "";
         var _loc25_:Boolean = false;
         var _loc26_:int = 0;
         while(_loc26_ < _loc3_)
         {
            _loc28_ = _loc5_[_loc26_].split("|");
            _loc29_ = _loc6_[_loc26_].split("|");
            switch(int(_loc28_[0]))
            {
               case AffixType.type1:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc17_ = int(_loc28_[1]) + int(_loc29_[1]) * _loc4_ + "";
                  }
                  else
                  {
                     _loc17_ = int(_loc28_[1]) + "";
                  }
                  break;
               case AffixType.type3:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc7_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 100 + "";
                  }
                  else
                  {
                     _loc7_ = int(_loc28_[1]) / 100 + "";
                  }
                  break;
               case AffixType.type43:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc7_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000 + "%";
                  }
                  else
                  {
                     _loc7_ = int(_loc28_[1]) / 10000 + "%";
                  }
                  break;
               case AffixType.type4:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc8_ += (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 100 + "";
                  }
                  else
                  {
                     _loc8_ += int(_loc28_[1]) / 100 + "";
                  }
                  break;
               case AffixType.type44:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc8_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000 + "%";
                  }
                  else
                  {
                     _loc8_ = int(_loc28_[1]) / 10000 + "%";
                  }
                  break;
               case AffixType.type5:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc9_ += (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 100;
                  }
                  else
                  {
                     _loc9_ += int(_loc28_[1]) / 100;
                  }
                  break;
               case AffixType.type45:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc9_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000 + "%";
                  }
                  else
                  {
                     _loc9_ = int(_loc28_[1]) / 10000 + "%";
                  }
                  break;
               case AffixType.type6:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc11_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc11_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type7:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc13_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc13_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type8:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc12_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc12_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type9:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc14_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc14_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type10:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc16_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc16_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type11:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc15_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc15_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type35:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc19_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc19_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type36:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc22_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc22_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type37:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc21_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc21_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type38:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc24_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc24_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type39:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc20_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc20_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type40:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc23_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc23_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
            }
            _loc26_++;
         }
         if(_loc10_)
         {
            _loc27_ = UIManager.getUISkin("line2");
            _loc27_.width = 170;
            _loc27_.x = 5;
            _loc27_.y = this.h;
            this.h += 6;
            addChild(_loc27_);
            this.h += this.addItem(Globalization.getString("infoMc.41"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc7_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.36") + "<font color=\'#00ff00\'>+" + _loc7_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc8_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.38") + "<font color=\'#00ff00\'>+" + _loc8_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc9_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.37") + "<font color=\'#00ff00\'>+" + _loc9_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         if(_loc25_)
         {
            _loc27_ = UIManager.getUISkin("line2");
            _loc27_.width = 170;
            _loc27_.x = 5;
            _loc27_.y = this.h;
            this.h += 6;
            addChild(_loc27_);
            this.h += this.addItem(Globalization.getString("infoMc.42"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc30_ = this.h;
            _loc31_ = this.h;
            _loc30_ = _loc30_ + (this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc19_ + "</font>",20,_loc30_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc19_ != "" && (_loc30_);
            _loc30_ = _loc30_ + (this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc21_ + "</font>",20,_loc30_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc21_ != "" && (_loc30_);
            _loc30_ = _loc30_ + (this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc20_ + "</font>",20,_loc30_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc20_ != "" && (_loc30_);
            _loc32_ = _loc30_ == this.h ? 20 : 100;
            _loc31_ = _loc31_ + (this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc22_ + "</font>",_loc32_,_loc31_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc22_ != "" && (_loc31_);
            _loc31_ = _loc31_ + (this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc24_ + "</font>",_loc32_,_loc31_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc24_ != "" && (_loc31_);
            _loc31_ = _loc31_ + (this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc23_ + "</font>",_loc32_,_loc31_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc23_ != "" && (_loc31_);
            this.h = _loc30_ > _loc31_ ? _loc30_ : _loc31_;
         }
         if(_loc18_)
         {
            _loc27_ = UIManager.getUISkin("line2");
            _loc27_.width = 170;
            _loc27_.x = 5;
            _loc27_.y = this.h;
            this.h += 6;
            addChild(_loc27_);
            this.h += this.addItem(Globalization.getString("infoMc.43"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc33_ = this.h;
            _loc34_ = this.h;
            _loc33_ = _loc33_ + (this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc11_ + "</font>",20,_loc33_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc11_ != "" && (_loc33_);
            _loc33_ = _loc33_ + (this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc13_ + "</font>",20,_loc33_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc13_ != "" && (_loc33_);
            _loc33_ = _loc33_ + (this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc12_ + "</font>",20,_loc33_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc12_ != "" && (_loc33_);
            _loc35_ = _loc33_ == this.h ? 20 : 100;
            _loc34_ = _loc34_ + (this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc14_ + "</font>",_loc35_,_loc34_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc14_ != "" && (_loc34_);
            _loc34_ = _loc34_ + (this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc16_ + "</font>",_loc35_,_loc34_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc16_ != "" && (_loc34_);
            _loc34_ = _loc34_ + (this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc15_ + "</font>",_loc35_,_loc34_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc15_ != "" && (_loc34_);
            this.h = _loc33_ > _loc34_ ? _loc33_ : _loc34_;
            _loc17_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.51") + "<font color=\'#00ff00\'>+" + _loc17_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         _loc27_ = UIManager.getUISkin("line2");
         _loc27_.width = 170;
         _loc27_.x = 5;
         _loc27_.y = this.h;
         this.h += 6;
         addChild(_loc27_);
         if(param1.mist_level > 0)
         {
            _loc36_ = int(ItemQualityInfo.getQualityColor(param1.quality));
            _loc37_ = StringFormatter.format({
               "item":param2,
               "temp":param1
            },StringFormatter.MODE_PARTNERDRESS_WAKE_LIST);
            this.h += this.addItem(Globalization.getString("finestrength.3"),5,this.h,TextFormatLib.format_0xE15E07_12px,_loc36_).textHeight + 5;
            _loc38_ = this.addItem(_loc37_,11,this.h,TextFormatLib.format_0xE15E07_12px,_loc36_,true,4).textHeight;
            _loc39_ = new RichTextArea(35,_loc38_ + 10);
            _loc39_.textField.defaultTextFormat = TextFormatLib.format_0xfcff00_12px;
            _loc39_.configXML = <root>
										<icon iconUrl='miniStar' iconType="uiSkin" iconStr=":]"/>
									</root>;
            _loc39_.x = 144;
            _loc39_.y = this.h;
            addChild(_loc39_);
            this.h += _loc38_ + 5;
         }
         _loc27_ = UIManager.getUISkin("line2");
         _loc27_.width = 170;
         _loc27_.x = 5;
         _loc27_.y = this.h;
         this.h += 6;
         addChild(_loc27_);
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true,0,true).textHeight + 5;
         this.w = 185;
         this.updateBG(this.w,this.h);
      }
      
      private function showDevilFruit(param1:Template_DevilFruit, param2:game.items.framework.items.Item) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:Number = NaN;
         var _loc7_:RichTextArea = null;
         if(Boolean(param2) && DevilFruit(param2).level != 0)
         {
            this.addItem("+" + DevilFruit(param2).level,this.reinforce_levelX,5,TextFormatLib.red_14px);
         }
         this.addQualityInfo(param1.quality);
         if(param2)
         {
            if(param1.up_id != 0)
            {
               this.addItem("[" + Globalization.getString("Globalization.17") + "]：",5,this.h,TextFormatLib.format_0xFFF5CE_12px);
               if(DevilFruit(param2).level >= param1.max_lv)
               {
                  this.h += this.addItem(Globalization.getString("infoMc.4"),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
               }
               else
               {
                  this.h += this.addItem(DevilFruit(param2).levelExp + "/" + this.getNextLvNeedExp(param1.up_id,DevilFruit(param2).level),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
               }
            }
            this.addItem("[" + Globalization.dengji + "]：",5,this.h,TextFormatLib.format_0xFFF5CE_12px);
            this.h += this.addItem("Lv." + DevilFruit(param2).level,50,this.h,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(param1.quality)).textHeight + 5;
         }
         _loc3_ = this.getShowEffect(param1);
         if(_loc3_)
         {
            this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
            this.h += this.addItem(_loc3_,50,this.h,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(param1.quality)).textHeight + 5;
         }
         _loc3_ = "";
         if(param2)
         {
            _loc3_ = StringFormatter.format(param2,StringFormatter.MODE_REFRESH_ABILITYLIST);
         }
         else
         {
            _loc3_ = StringFormatter.format(param1,StringFormatter.MODE_REFRESH_ABILITYLIST);
         }
         if(_loc3_ != "")
         {
            this.h += this.addItem("[" + Globalization.getString("trainHero.6") + "]：",5,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
            this.h += this.addItem(_loc3_,25,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
         }
         if(Boolean(param2) && DevilFruit(param2).level != 0)
         {
            this.h += this.addItem(param1.getInfoByLv(DevilFruit(param2).level),5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
         }
         else
         {
            this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
         }
         if(param1.can_fining == "1")
         {
            if(param2)
            {
               this.addItem(Globalization.getString("finestrength.2"),5,this.h,TextFormatLib.format_0x00FF00_12px);
               this.h += this.addItem("Lv." + DevilFruit(param2).evo_level,66,this.h,TextFormatLib.red_14px).textHeight + 5;
            }
            else
            {
               this.addItem(Globalization.getString("finestrength.2"),5,this.h,TextFormatLib.format_0x00FF00_12px);
               this.h += this.addItem("Lv.0",66,this.h,TextFormatLib.red_14px).textHeight + 5;
            }
            if(param2)
            {
               _loc3_ = StringFormatter.format(param2,StringFormatter.MODE_FRUITFINE_PROPERTY);
            }
            else
            {
               _loc3_ = StringFormatter.format(param1,StringFormatter.MODE_FRUITFINE_PROPERTY);
            }
            if(_loc3_ != "")
            {
               this.h += this.addItem(_loc3_,25,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
            }
            if(param1.mist_level_limit.length > 0)
            {
               _loc4_ = int(ItemQualityInfo.getQualityColor(param1.quality));
               _loc5_ = StringFormatter.format({
                  "item":param2,
                  "temp":param1
               },StringFormatter.MODE_FRUITFINE_WAKE_LIST);
               this.h += this.addItem(Globalization.getString("finestrength.3"),5,this.h,TextFormatLib.format_0xE15E07_12px,_loc4_).textHeight + 5;
               _loc6_ = this.addItem(_loc5_,25,this.h,TextFormatLib.format_0xE15E07_12px,_loc4_,true,4).textHeight;
               _loc7_ = new RichTextArea(35,_loc6_ + 10);
               _loc7_.textField.defaultTextFormat = TextFormatLib.format_0xfcff00_12px;
               _loc7_.configXML = <root>
											<icon iconUrl='miniStar' iconType="uiSkin" iconStr=":]"/>
										</root>;
               _loc7_.x = 144;
               _loc7_.y = this.h;
               addChild(_loc7_);
               this.h += _loc6_ + 5;
            }
         }
      }
      
      private function getShowEffect(param1:Template_DevilFruit) : String
      {
         if(param1.effectType == "")
         {
            return null;
         }
         var _loc2_:Array = param1.effectType.split("|");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:String = "";
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            switch(int(_loc2_[_loc5_]))
            {
               case 1:
                  _loc4_ += Globalization.getString("infoMc.76");
                  break;
               case 2:
                  _loc4_ += Globalization.getString("infoMc.77");
                  break;
               case 3:
                  _loc4_ += Globalization.getString("infoMc.78");
                  break;
               case 4:
                  _loc4_ += Globalization.getString("infoMc.79");
                  break;
               case 5:
                  _loc4_ += Globalization.getString("infoMc.80");
                  break;
               case 6:
                  _loc4_ += Globalization.getString("infoMc.88");
            }
            if(_loc5_ < _loc3_ - 1)
            {
               _loc4_ += ",";
            }
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function getNextLvNeedExp(param1:int, param2:int) : int
      {
         var nextLevel:int = 0;
         var upXML:XML = null;
         var up_id:int = param1;
         var level:int = param2;
         nextLevel = level + 1;
         upXML = XmlManager.getXml("experiencelevelup").children().(@id == up_id)[0];
         return int(upXML.attribute("exp_lv" + nextLevel));
      }
      
      private function showRandomPacks(param1:Template_RandomPacks, param2:game.items.framework.items.Item) : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:uint = 0;
         var _loc6_:String = null;
         this.addQualityInfo(param1.quality);
         if(param1.use_minRoleLv > 0)
         {
            _loc5_ = 0;
            if(MainData.getInstance().groupData.roleModle)
            {
               if(param1.use_minRoleLv > MainData.getInstance().groupData.roleModle.level)
               {
                  _loc5_ = ColorLib.red;
               }
               else
               {
                  _loc5_ = ColorLib.green;
               }
            }
            else
            {
               _loc5_ = ColorLib.green;
            }
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.9"),param1.use_minRoleLv),5,this.h,TextFormatLib.white_12px,_loc5_).textHeight + 5;
         }
         if(param1.delayOpenTime > 0)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.10"),param1.delayOpenTime),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
            _loc3_ = true;
         }
         if(param1.use_needItem > 0)
         {
            _loc6_ = ItemManager.getInstance().getItemTemplate(param1.use_needItem.toString()).name + "* " + param1.use_needNum;
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.11"),_loc6_),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
            _loc3_ = true;
         }
         if(param1.use_costBely > 0)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.12"),param1.use_costBely),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
            _loc3_ = true;
         }
         if(param1.use_costGold > 0)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.13"),param1.use_costGold),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
            _loc3_ = true;
         }
         var _loc4_:UISkin = UIManager.getUISkin("line2");
         _loc4_.width = 170;
         _loc4_.x = 5;
         _loc4_.y = this.h;
         this.h += 6;
         addChild(_loc4_);
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showDirectUseItem(param1:Template_DirectUse, param2:game.items.framework.items.Item) : void
      {
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:HeroDetailDataForWatch = null;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:String = null;
         var _loc16_:DisplayObject = null;
         this.addQualityInfo(param1.quality);
         this.h += this.addItem(Globalization.getString("infoMc.14"),5,this.h,TextFormatLib.format_0xE15E07_12px).textHeight + 5;
         var _loc3_:String = "";
         if(param1.use_getBely_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.20"),param1.use_getBely_num) + "\n";
         }
         if(param1.use_getPrestige_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.19"),param1.use_getPrestige_num) + "\n";
         }
         if(param1.use_getExperience_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.18"),param1.use_getExperience_num) + "\n";
         }
         if(param1.use_getFood_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.15"),param1.use_getFood_num) + "\n";
         }
         if(param1.use_getMobility_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.16"),param1.use_getMobility_num) + "\n";
         }
         if(param1.use_getBlood_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.21"),param1.use_getBlood_num) + "\n";
         }
         if(param1.use_getGold_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.17"),param1.use_getGold_num) + "\n";
         }
         if(param1.use_getEnergy_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.71"),param1.use_getEnergy_num) + "\n";
         }
         if(param1.use_getElement_num > 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.70"),param1.use_getElement_num) + "\n";
         }
         if(param1.use_getHtid != 0)
         {
            _loc3_ += HeroDataUtil.indexHeroNameBytid(param1.use_getHtid) + "\n";
         }
         if(param1.use_getXunbao_num != 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.52"),param1.use_getXunbao_num) + "\n";
         }
         if(param1.use_getZhizuo_num != 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.53"),param1.use_getZhizuo_num) + "\n";
         }
         if(param1.use_getHonour_num != 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.75"),param1.use_getHonour_num) + "\n";
         }
         if(param1.use_getImprint_num != 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("useItem.4"),param1.use_getImprint_num) + "\n";
         }
         if(param1.use_getGemjifen_num != 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("useItem.5"),param1.use_getGemjifen_num) + "\n";
         }
         if(param1.use_getPurplesoul_num != 0)
         {
            _loc3_ += StringUtil.substitute(Globalization.getString("infoMc.74"),param1.use_getPurplesoul_num) + "\n";
         }
         if(param1.use_getBbscore != 0)
         {
            _loc3_ += Globalization.getString("infoMc.84") + "：" + param1.use_getBbscore + "\n";
         }
         if(param1.use_getGemessence != 0)
         {
            _loc3_ += Globalization.getString("explore.117") + "：" + param1.use_getGemessence + "\n";
         }
         if(param1.use_getsealSoul != 0)
         {
            _loc3_ += Globalization.getString("infoMc.85") + "：" + param1.use_getsealSoul + "\n";
         }
         if(param1.use_getZhizuored_num != 0)
         {
            _loc3_ += Globalization.getString("infoMc.87") + "：" + param1.use_getZhizuored_num + "\n";
         }
         if(param1.use_getXunbaored_num != 0)
         {
            _loc3_ += Globalization.getString("infoMc.86") + "：" + param1.use_getXunbaored_num + "\n";
         }
         if(param1.use_getDomineer != "")
         {
            _loc5_ = param1.use_getDomineer.split("|");
            if(_loc5_[0] == "1")
            {
               _loc3_ += Globalization.getString("ManlyModule.2");
            }
            else if(_loc5_[0] == "2")
            {
               _loc3_ += Globalization.getString("ManlyModule.3");
            }
            else if(_loc5_[0] == "3")
            {
               _loc3_ += Globalization.getString("ManlyModule.4");
            }
            else if(_loc5_[0] == "4")
            {
               _loc3_ += Globalization.getString("manlyRoleHero.7");
            }
            else
            {
               _loc3_ += Globalization.getString("manlySawlu.1");
            }
            _loc3_ += "：" + _loc5_[1] + "\n";
         }
         if(param1.use_getBoat_strong != "")
         {
            _loc6_ = String(param1.use_getBoat_strong).split("|");
            if(_loc6_[0] != 0)
            {
               _loc3_ += Globalization.getString("worldBoatStr.7") + " +" + _loc6_[0] + "\n";
            }
            if(_loc6_[1] != 0)
            {
               _loc3_ += Globalization.getString("worldBoatStr.8") + " +" + _loc6_[1] + "\n";
            }
            if(_loc6_[2] != 0)
            {
               _loc3_ += Globalization.getString("worldBoatStr.9") + " +" + _loc6_[2] + "\n";
            }
         }
         if(param1.use_getExp_num != 0)
         {
            _loc3_ += "EXP：" + param1.use_getExp_num + "\n";
         }
         if(param1.use_getHtiditem_num != "")
         {
            _loc7_ = param1.use_getHtiditem_num.split(",");
            _loc8_ = int(_loc7_.length);
            _loc9_ = MainData.getInstance().groupData.roleModle.htid;
            _loc10_ = 0;
            while(_loc10_ < _loc8_)
            {
               _loc11_ = _loc7_[_loc10_].split("|");
               if(_loc9_ == _loc11_[0])
               {
                  _loc3_ += MessageReceive.getItemColorName(_loc11_[1]) + " * " + _loc11_[2] + "\n";
                  break;
               }
               _loc10_++;
            }
         }
         this.h += this.addItem(_loc3_,25,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
         var _loc4_:UISkin = UIManager.getUISkin("line2");
         _loc4_.width = 170;
         _loc4_.x = 5;
         _loc4_.y = this.h;
         this.h += 6;
         addChild(_loc4_);
         if(param1.use_getHtid != 0)
         {
            _loc12_ = new HeroDetailDataForWatch({"htid":param1.use_getHtid});
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.33"),HeroDataUtil.getHeroStarLevel(param1.use_getHtid)),5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            this.h += this.addItem(Globalization.getString("infoMc.34") + _loc12_.skillInfo.nomalSkill.name,5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            this.h += this.addItem(Globalization.getString("infoMc.35") + _loc12_.skillInfo.killSkill.name,5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            _loc4_ = UIManager.getUISkin("line2");
            _loc4_.width = 170;
            _loc4_.x = 5;
            _loc4_.y = this.h;
            this.h += 6;
            addChild(_loc4_);
            _loc13_ = "<font color=\'#00ff00\'>(" + NumberHelper.getNumberString(_loc12_.baseStrength,0) + " + 0)</font>";
            _loc14_ = "<font color=\'#00ff00\'>(" + NumberHelper.getNumberString(_loc12_.baseAgile,0) + " + 0)</font>";
            _loc15_ = "<font color=\'#00ff00\'>(" + NumberHelper.getNumberString(_loc12_.baseIntelligence,0) + " + 0)</font>";
            this.h += this.addItem(Globalization.getString("infoMc.36") + Math.floor(_loc12_.baseStrength) + _loc13_,5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            this.h += this.addItem(Globalization.getString("infoMc.38") + Math.floor(_loc12_.baseAgile) + _loc14_,5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            this.h += this.addItem(Globalization.getString("infoMc.37") + Math.floor(_loc12_.baseIntelligence) + _loc15_,5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            _loc4_ = UIManager.getUISkin("line2");
            _loc4_.width = 170;
            _loc4_.x = 5;
            _loc4_.y = this.h;
            this.h += 6;
            addChild(_loc4_);
            _loc16_ = this.showGiftEffect(_loc12_.giftProperty.stringOfAtt,45,this.h);
            addChild(_loc16_);
            _loc16_ = this.showGiftEffect(_loc12_.giftProperty.stringOfAttDef,125,this.h);
            addChild(_loc16_);
            this.addItem(Globalization.getString("HeroInfoModule.9"),5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight;
            this.h += this.addItem(Globalization.getString("HeroInfoModule.10"),85,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            _loc16_ = this.showGiftEffect(_loc12_.giftProperty.stringOfKill,45,this.h);
            addChild(_loc16_);
            _loc16_ = this.showGiftEffect(_loc12_.giftProperty.stringOfKillDef,125,this.h);
            addChild(_loc16_);
            this.addItem(Globalization.getString("HeroInfoModule.11"),5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight;
            this.h += this.addItem(Globalization.getString("HeroInfoModule.12"),85,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            _loc16_ = this.showGiftEffect(_loc12_.giftProperty.stringOfMgi,45,this.h);
            addChild(_loc16_);
            _loc16_ = this.showGiftEffect(_loc12_.giftProperty.stringOfMgiDef,125,this.h);
            addChild(_loc16_);
            this.addItem(Globalization.getString("HeroInfoModule.13"),5,this.h,TextFormatLib.format_0xFFED89_12px).textHeight;
            this.h += this.addItem(Globalization.getString("HeroInfoModule.14"),85,this.h,TextFormatLib.format_0xFFED89_12px).textHeight + 5;
            _loc4_ = UIManager.getUISkin("line2");
            _loc4_.width = 170;
            _loc4_.x = 5;
            _loc4_.y = this.h;
            this.h += 6;
            addChild(_loc4_);
         }
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showGift(param1:Template_Gift, param2:game.items.framework.items.Item) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:String = null;
         this.addQualityInfo(param1.quality);
         this.h += this.addItem(Globalization.getString("infoMc.14"),5,this.h,TextFormatLib.format_0xE15E07_12px).textHeight + 5;
         var _loc3_:String = StringFormatter.format(param1,StringFormatter.MODE_REFRESH_GIFT_ITEMLIST);
         this.h += this.addItem(_loc3_,25,this.h,TextFormatLib.format_0xFFB932_12px,0).textHeight + 5;
         var _loc4_:UISkin = UIManager.getUISkin("line2");
         _loc4_.width = 170;
         _loc4_.x = 5;
         _loc4_.y = this.h;
         this.h += 6;
         addChild(_loc4_);
         if(param1.use_minRoleLv > 0)
         {
            _loc5_ = 0;
            if(param1.use_minRoleLv > MainData.getInstance().groupData.roleModle.level)
            {
               _loc5_ = ColorLib.red;
            }
            else
            {
               _loc5_ = ColorLib.green;
            }
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.9"),param1.use_minRoleLv),5,this.h,TextFormatLib.white_12px,_loc5_).textHeight + 5;
         }
         if(param1.delayOpenTime > 0)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.10"),param1.delayOpenTime),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
         }
         if(param1.use_needItem > 0)
         {
            _loc6_ = ItemManager.getInstance().getItemTemplate(param1.use_needItem.toString()).name + "* " + param1.use_needNum;
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.11"),_loc6_),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
         }
         if(param1.use_costBely > 0)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.12"),param1.use_costBely),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
         }
         if(param1.use_costGold > 0)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.13"),param1.use_costGold),5,this.h,TextFormatLib.white_12px,ColorLib.red).textHeight + 5;
         }
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showShipEquipment(param1:Template_ShipEquipment, param2:game.items.framework.items.Item) : void
      {
         if(Boolean(param2) && ShipEquipment(param2).reinforce_level > 0)
         {
            this.addItem("+" + ShipEquipment(param2).reinforce_level,this.reinforce_levelX,5,TextFormatLib.red_14px);
         }
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(EquipmentsType.getNameByType(param1.type).toString(),50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.23"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.24"),param1.lvLimit),50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         var _loc3_:String = Globalization.getString("info.1");
         var _loc4_:String = StringFormatter.format({
            "item":param2,
            "temp":param1
         },StringFormatter.MODE_REFRESH_BODY_LIST);
         if(_loc4_ != "")
         {
            this.h += this.addItem(_loc3_,5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            this.h += this.addItem(_loc4_,25,this.h,TextFormatLib.format_0xFFB932_12px,0).textHeight + 5;
         }
         var _loc5_:UISkin = UIManager.getUISkin("line2");
         _loc5_.width = 170;
         _loc5_.x = 5;
         _loc5_.y = this.h;
         this.h += 6;
         addChild(_loc5_);
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showEquipment(param1:Template_Equipment, param2:game.items.framework.items.Item) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Array = null;
         var _loc12_:Sprite = null;
         var _loc13_:int = 0;
         var _loc14_:UISkin = null;
         var _loc15_:Object = null;
         var _loc16_:String = null;
         var _loc17_:String = null;
         var _loc18_:Array = null;
         var _loc19_:Object = null;
         var _loc20_:String = null;
         var _loc21_:Gem = null;
         var _loc22_:UISkin = null;
         var _loc23_:Icon = null;
         var _loc24_:Template_Gem = null;
         var _loc25_:String = null;
         var _loc26_:String = null;
         var _loc27_:String = null;
         var _loc28_:UISkin = null;
         var _loc29_:int = 0;
         if(Boolean(param2) && Equipment(param2).reinforce_level > 0)
         {
            this.addItem("+" + Equipment(param2).reinforce_level,this.reinforce_levelX,5,TextFormatLib.red_14px);
         }
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(EquipmentsType.getNameByType(param1.type).toString(),50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.23"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         var _loc3_:String = StringUtil.substitute(Globalization.getString("infoMc.24"),param1.lvLimit);
         _loc3_ = _loc3_ + StringUtil.substitute(Globalization.getString("infoMc.50"),param1.equip_needRebirthNum);
         param1.equip_needRebirthNum != Config.MAX_REBIRTHNUM && (_loc3_);
         this.h += this.addItem(_loc3_,50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         var _loc4_:String = Globalization.getString("info.1");
         var _loc5_:String = StringFormatter.format({
            "item":param2,
            "temp":param1
         },StringFormatter.MODE_REFRESH_BODY_LIST);
         if(_loc5_ != "")
         {
            this.h += this.addItem(_loc4_,5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            this.h += this.addItem(_loc5_,25,this.h,TextFormatLib.format_0xFFB932_12px,0).textHeight + 5;
         }
         var _loc6_:UISkin = UIManager.getUISkin("line2");
         _loc6_.width = 170;
         _loc6_.x = 5;
         _loc6_.y = this.h;
         this.h += 6;
         addChild(_loc6_);
         if(Boolean(param2) && Boolean(param1.canGilding) && Equipment(param2).gildlevel > 0)
         {
            _loc4_ = Globalization.getString("infoMc.73");
            _loc5_ = StringFormatter.format(param2,StringFormatter.MODE_EQUIPMENT_GILD_LIST);
            if(_loc5_ != "")
            {
               this.h += this.addItem(_loc4_,5,this.h,TextFormatLib.format_0xFFF600_12px).textHeight + 5;
               _loc7_ = 10;
               _loc8_ = Equipment(param2).gildlevel;
               _loc9_ = _loc8_ / _loc7_;
               _loc10_ = _loc8_ % _loc7_;
               _loc11_ = ["nonStarmini","miniStar","redStarMini","purpleStarMini"];
               _loc12_ = new Sprite();
               addChild(_loc12_);
               _loc13_ = 0;
               while(_loc13_ < _loc7_)
               {
                  _loc14_ = UIManager.getUISkin(_loc11_[_loc9_]);
                  _loc12_.addChild(_loc14_);
                  _loc14_.x = 25 + _loc13_ * 15;
                  _loc14_.y = this.h;
                  if(_loc13_ < _loc10_)
                  {
                     _loc12_.removeChildAt(_loc13_);
                     _loc14_ = UIManager.getUISkin(_loc11_[_loc9_ + 1]);
                     _loc12_.addChild(_loc14_);
                     _loc14_.x = 25 + _loc13_ * 15;
                     _loc14_.y = this.h;
                  }
                  _loc13_++;
               }
               this.h += 18;
               this.h += this.addItem(_loc5_,25,this.h,TextFormatLib.format_0xFFF600_12px,0).textHeight + 5;
               _loc6_ = UIManager.getUISkin("line2");
               _loc6_.width = 170;
               _loc6_.x = 5;
               _loc6_.y = this.h;
               this.h += 6;
               addChild(_loc6_);
            }
         }
         if(Boolean(param2) && Equipment(param2).potentiality.length != 0)
         {
            _loc15_ = {
               "max":param1.maxNumPotentiality,
               "potentiality":Equipment(param2).potentiality
            };
            _loc16_ = StringFormatter.format(_loc15_,StringFormatter.MODE_REFRESH_POTENTIAL);
            _loc17_ = StringFormatter.format(Equipment(param2).potentiality,StringFormatter.MODE_REFRESH_POTENTIAL_LIST);
            this.h += this.addItem(_loc16_,5,this.h,TextFormatLib.format_0x00FF00_12px,ColorLib.purple).textHeight + 5;
            this.h += this.addItem(_loc17_,25,this.h,TextFormatLib.format_0x00FF00_12px,ColorLib.purple).textHeight + 5;
            _loc6_ = UIManager.getUISkin("line2");
            _loc6_.width = 170;
            _loc6_.x = 5;
            _loc6_.y = this.h;
            this.h += 6;
            addChild(_loc6_);
         }
         if(Boolean(param2) && Boolean(param1.slotsArr.length > 0) && Equipment(param2).getCurrentMaxSlotNum() > 0)
         {
            _loc18_ = param1.slotsArr;
            _loc19_ = {
               "max":_loc18_.length,
               "arm_enchanse":Equipment(param2).arm_enchanse
            };
            _loc20_ = StringFormatter.format(_loc19_,StringFormatter.MODE_REFRESH_GEM_TITLE);
            this.h += this.addItem(_loc20_,5,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
            for each(_loc21_ in Equipment(param2).arm_enchanse)
            {
               _loc23_ = new Icon();
               _loc24_ = Template_Gem(ItemManager.getInstance().getItemTemplate(_loc21_.itemTemplateID.toString()));
               _loc23_.setData(UrlManager.getEnchanceGemMiniIcon(_loc24_.stone_png));
               _loc23_.x = 25;
               _loc23_.y = this.h;
               addChild(_loc23_);
               _loc25_ = StringFormatter.format([_loc21_],StringFormatter.MODE_REFRESH_GEMNAME_LIST);
               _loc26_ = StringFormatter.format([_loc21_],StringFormatter.MODE_REFRESH_GEM_LIST);
               _loc27_ = StringFormatter.format([_loc21_],StringFormatter.MODE_GEM_PRINT_LIST);
               this.h += this.addItem(_loc25_,50,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
               this.h += this.addItem(_loc26_,50,this.h,TextFormatLib.format_0xE15E07_12px).textHeight + 5;
               if(_loc21_.printLv > 0)
               {
                  _loc28_ = UIManager.getUISkin("state_print");
                  _loc28_.x = 85;
                  _loc28_.y = this.h - 2;
                  addChild(_loc28_);
                  this.addItem("[" + Globalization.getString("gemSignature.3") + "]",50,this.h,TextFormatLib.format_verdana_0xFFF600_12px).textHeight + 5;
                  this.h += this.addItem(StringUtil.substitute(Globalization.getString("buyKongdaobei2"),_loc21_.printLv),110,this.h,TextFormatLib.format_verdana_0xFFF600_12px).textHeight + 5;
                  this.h += this.addItem(_loc27_,50,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
               }
            }
            if(param1.slotsArr.length > Equipment(param2).getCurrentMaxSlotNum())
            {
               _loc29_ = int(param1.slotsArr[Equipment(param2).getCurrentMaxSlotNum() - 1]);
               if(_loc29_)
               {
                  this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.25"),_loc29_),25,this.h,TextFormatLib.format_0xE15E07_12px).textHeight + 5;
               }
            }
            _loc22_ = UIManager.getUISkin("line2");
            _loc22_.width = 170;
            _loc22_.x = 5;
            _loc22_.y = this.h;
            this.h += 6;
            addChild(_loc22_);
         }
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showTreasure(param1:Template_Treasure, param2:game.items.framework.items.Item) : void
      {
         var _loc9_:UISkin = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:Array = null;
         var _loc15_:Number = NaN;
         var _loc16_:RichTextArea = null;
         var _loc17_:UISkin = null;
         var _loc18_:int = 0;
         var _loc19_:String = null;
         var _loc20_:Array = null;
         var _loc21_:Number = NaN;
         var _loc22_:RichTextArea = null;
         var _loc23_:UISkin = null;
         if(Boolean(param2) && TreasureItem(param2).reinforce_level > 0)
         {
            this.addItem("+" + TreasureItem(param2).reinforce_level,this.reinforce_levelX,5,TextFormatLib.red_14px);
         }
         var _loc3_:int = param1.noun_score;
         if(param2)
         {
            _loc3_ = TreasureItem(param2).getNounScore();
         }
         var _loc4_:Label = new Label("",TextFormatLib.format_0xFDE0FF_14px,[FilterLib.glow_0xE000A9]);
         _loc4_.autoSize = "center";
         _loc4_.x = 5;
         _loc4_.y = this.h;
         _loc4_.width = 66;
         _loc4_.text = _loc3_.toString();
         addChild(_loc4_);
         this.h += 10;
         var _loc5_:UISkin = UIManager.getUISkin("bj_score");
         _loc5_.x = 5;
         _loc5_.y = this.h;
         addChild(_loc5_);
         this.h += _loc4_.textHeight + 10;
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(EquipmentsType.getTreasureNameByType(param1.type).toString(),50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.23"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         var _loc6_:String = StringUtil.substitute(Globalization.getString("infoMc.24"),param1.lvLimit);
         _loc6_ = _loc6_ + StringUtil.substitute(Globalization.getString("infoMc.50"),param1.equip_needRebirthNum);
         param1.equip_needRebirthNum != Config.MAX_REBIRTHNUM && (_loc6_);
         this.h += this.addItem(_loc6_,50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         var _loc7_:String = Globalization.getString("info.1");
         var _loc8_:String = StringFormatter.format({
            "item":param2,
            "temp":param1
         },StringFormatter.MODE_REFRESH_BODY_LIST);
         if(_loc8_ != "")
         {
            this.h += this.addItem(_loc7_,5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            this.h += this.addItem(_loc8_,25,this.h,TextFormatLib.format_0xFFB932_12px,0).textHeight + 5;
            _loc9_ = UIManager.getUISkin("line2");
            _loc9_.width = 170;
            _loc9_.x = 5;
            _loc9_.y = this.h;
            this.h += 6;
            addChild(_loc9_);
         }
         if(param1.max_sealLayer > 0)
         {
            _loc10_ = param2 ? TreasureItem(param2).openSealNum : 0;
            _loc11_ = param1.max_sealLayer;
            _loc12_ = StringUtil.substitute(Globalization.getString("infoMc.61"),_loc10_,_loc11_);
            _loc13_ = StringFormatter.format({
               "item":param2,
               "temp":param1
            },StringFormatter.MODE_TREASURE_SEAL_LIST);
            this.h += this.addItem(_loc12_,5,this.h,TextFormatLib.format_0xFFF5CE_12px,ColorLib.purple).textHeight + 5;
            _loc14_ = _loc13_.split("|");
            _loc15_ = this.addItem(_loc14_[0],25,this.h,TextFormatLib.format_0xDE23AA_12px,0,false,4).textHeight;
            _loc16_ = new RichTextArea(35,_loc15_ + 10);
            _loc16_.textField.defaultTextFormat = TextFormatLib.format_0xfcff00_12px;
            _loc16_.configXML = <root>
										<icon iconUrl='miniStar' iconType="uiSkin" iconStr=":]"/>
									</root>;
            _loc16_.richText = _loc14_[1];
            _loc16_.x = 144;
            _loc16_.y = this.h;
            addChild(_loc16_);
            this.h += _loc15_ + 5;
            _loc17_ = UIManager.getUISkin("line2");
            _loc17_.width = 170;
            _loc17_.x = 5;
            _loc17_.y = this.h;
            this.h += 6;
            addChild(_loc17_);
         }
         if(param1.wakeProperties.length > 0)
         {
            _loc18_ = int(ItemQualityInfo.getQualityColor(param1.quality));
            _loc19_ = StringFormatter.format({
               "item":param2,
               "temp":param1
            },StringFormatter.MODE_TREASURE_WAKE_LIST);
            this.h += this.addItem(Globalization.getString("infoMc.64"),5,this.h,TextFormatLib.format_0xE15E07_12px,_loc18_).textHeight + 5;
            _loc20_ = _loc19_.split("|");
            _loc21_ = this.addItem(_loc20_[0],25,this.h,TextFormatLib.format_0xE15E07_12px,_loc18_,false,4).textHeight;
            _loc22_ = new RichTextArea(35,_loc21_ + 10);
            _loc22_.textField.defaultTextFormat = TextFormatLib.format_0xfcff00_12px;
            _loc22_.configXML = <root>
										<icon iconUrl='miniStar' iconType="uiSkin" iconStr=":]"/>
									</root>;
            _loc22_.richText = _loc20_[1];
            _loc22_.x = 144;
            _loc22_.y = this.h;
            addChild(_loc22_);
            this.h += _loc21_ + 5;
            _loc23_ = UIManager.getUISkin("line2");
            _loc23_.width = 170;
            _loc23_.x = 5;
            _loc23_.y = this.h;
            this.h += 6;
            addChild(_loc23_);
         }
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showEquipAppend(param1:Template_Equipment, param2:game.items.framework.items.Item, param3:Array) : void
      {
         var suitId:int = 0;
         var suitXML:XML = null;
         var suitName:String = null;
         var equipList:Array = null;
         var totalNum:int = 0;
         var ownArr:Array = null;
         var arr:Array = null;
         var i:int = 0;
         var equipItem:String = null;
         var addLabel:Label = null;
         var suitTemp:Template_Equipment = null;
         var tempId:String = null;
         var line1:UISkin = null;
         var propertyList:String = null;
         var line2:UISkin = null;
         var temp:Template_Equipment = param1;
         var item:game.items.framework.items.Item = param2;
         var hasArr:Array = param3;
         suitId = temp.suit_id;
         suitXML = XmlManager.getXml("allblue_darkgoldequip").children().(@id == suitId)[0];
         suitName = suitXML.@name;
         equipList = String(suitXML.@equipmentId).split(",");
         totalNum = int(equipList.length);
         ownArr = [];
         arr = [];
         i = 0;
         while(i < hasArr.length)
         {
            arr.push(String(hasArr[i].id));
            i++;
         }
         for each(equipItem in equipList)
         {
            if(arr.indexOf(equipItem) != -1)
            {
               ownArr.push(equipItem);
            }
         }
         this.addItem(StringUtil.substitute(Globalization.getString("infoMc.82"),suitName,ownArr.length,totalNum),5,5,TextFormatLib.format_0xFFB932_14px,ItemQualityInfo.getQualityColor(temp.quality)).width + 6;
         for each(tempId in equipList)
         {
            suitTemp = ItemManager.getInstance().getItemTemplate(tempId) as Template_Equipment;
            if(arr.indexOf(tempId) != -1)
            {
               addLabel = this.addItem(suitTemp.name,10,this.h,TextFormatLib.format_0xFFF600_12px_verdana);
            }
            else
            {
               addLabel = this.addItem(suitTemp.name,10,this.h,TextFormatLib.grey_12px);
            }
            this.h += addLabel.textHeight + 5;
         }
         line1 = UIManager.getUISkin("line2");
         line1.width = 130;
         line1.x = 5;
         line1.y = this.h;
         this.h += 6;
         addChild(line1);
         propertyList = StringFormatter.format({
            "item":item,
            "temp":temp,
            "hasArr":hasArr
         },StringFormatter.MODE_EQUIP_SUIT_LIST);
         if(propertyList != "")
         {
            this.h += this.addItem(propertyList,10,this.h,TextFormatLib.format_0xFFF600_12px_verdana,0).textHeight + 5;
            line2 = UIManager.getUISkin("line2");
            line2.width = 130;
            line2.x = 5;
            line2.y = this.h;
            this.h += 6;
            addChild(line2);
         }
         this.h += this.addItem(suitXML.@tips,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true,0,false,140).textHeight + 5;
      }
      
      private function showTreasureAppend(param1:Template_Treasure, param2:game.items.framework.items.Item, param3:Array) : void
      {
         var suitId:int = 0;
         var suitXML:XML = null;
         var suitName:String = null;
         var treasureList:Array = null;
         var totalNum:int = 0;
         var addLabel:Label = null;
         var suitTemp:Template_Treasure = null;
         var tempId:String = null;
         var line1:UISkin = null;
         var propertyList:String = null;
         var line2:UISkin = null;
         var temp:Template_Treasure = param1;
         var item:game.items.framework.items.Item = param2;
         var hasArr:Array = param3;
         suitId = temp.suit_id;
         suitXML = XmlManager.getXml("treasureSuit").children().(@id == suitId)[0];
         suitName = suitXML.@name;
         treasureList = String(suitXML.@treasure).split(",");
         totalNum = int(treasureList.length);
         this.addItem(StringUtil.substitute(Globalization.getString("infoMc.82"),suitName,hasArr.length,totalNum),5,5,TextFormatLib.format_0xFFB932_14px,ItemQualityInfo.getQualityColor(temp.quality)).width + 6;
         for each(tempId in treasureList)
         {
            suitTemp = ItemManager.getInstance().getItemTemplate(tempId) as Template_Treasure;
            if(hasArr.indexOf(tempId) != -1)
            {
               addLabel = this.addItem(suitTemp.name,10,this.h,TextFormatLib.format_0xFFF600_12px_verdana);
            }
            else
            {
               addLabel = this.addItem(suitTemp.name,10,this.h,TextFormatLib.grey_12px);
            }
            this.h += addLabel.textHeight + 5;
         }
         line1 = UIManager.getUISkin("line2");
         line1.width = 130;
         line1.x = 5;
         line1.y = this.h;
         this.h += 6;
         addChild(line1);
         propertyList = StringFormatter.format({
            "item":item,
            "temp":temp,
            "hasArr":hasArr
         },StringFormatter.MODE_TREASURE_SUIT_LIST);
         if(propertyList != "")
         {
            this.h += this.addItem(propertyList,10,this.h,TextFormatLib.format_0xFFF600_12px_verdana,0).textHeight + 5;
            line2 = UIManager.getUISkin("line2");
            line2.width = 130;
            line2.x = 5;
            line2.y = this.h;
            this.h += 6;
            addChild(line2);
         }
         this.h += this.addItem(suitXML.@description,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true,0,false,140).textHeight + 5;
      }
      
      private function showGem(param1:Template_Gem, param2:game.items.framework.items.Item) : void
      {
         var _loc14_:int = 0;
         var _loc15_:IAffix = null;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:String = null;
         var _loc19_:String = null;
         var _loc20_:Array = null;
         var _loc21_:Number = NaN;
         var _loc22_:RichTextArea = null;
         var _loc23_:UISkin = null;
         var _loc24_:String = null;
         var _loc25_:RichTextArea = null;
         var _loc26_:String = null;
         var _loc27_:Object = null;
         var _loc28_:* = undefined;
         var _loc29_:UISkin = null;
         var _loc30_:IAffix = null;
         this.h += 20;
         this.addQualityInfo(param1.quality);
         if(param2)
         {
            this.addItem("[" + Globalization.getString("Globalization.17") + "]：",5,this.h,TextFormatLib.format_0xFFF5CE_12px);
            if(Gem(param2).level >= param1.maxLevel)
            {
               this.h += this.addItem(Globalization.getString("infoMc.4"),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            }
            else
            {
               this.h += this.addItem(Gem(param2).levelExp.toString() + "/" + Gem(param2).getNextLevelNeedExp(),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            }
            this.addItem("[" + Globalization.dengji + "]：",5,this.h,TextFormatLib.format_0xFFF5CE_12px);
            this.h += this.addItem("Lv." + Gem(param2).level,50,this.h,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(param1.quality)).textHeight + 5;
         }
         var _loc3_:String = Globalization.getString("info.1");
         var _loc4_:String = "";
         var _loc5_:int = param2 ? Gem(param2).level : 1;
         var _loc6_:uint = 1;
         while(_loc6_ < param1.numProperties + 1)
         {
            _loc14_ = param1["value" + _loc6_] + param1["property" + _loc6_ + "_grow"] * (_loc5_ - 1);
            _loc15_ = AffixManager.creatAffix(param1["property" + _loc6_],_loc14_);
            _loc4_ += "" + _loc15_.print() + "\n";
            _loc6_++;
         }
         this.h += this.addItem(_loc3_,5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         this.h += this.addItem(_loc4_,25,this.h,TextFormatLib.format_0xE15E07_12px).textHeight + 5;
         var _loc7_:String = param1.info.replace(/\\n/g,"\n");
         this.h += this.addItem(_loc7_,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
         var _loc8_:Array = param1.targetType;
         var _loc9_:uint = _loc8_.length;
         if(_loc9_ == 1 && int(_loc8_[0]) == 0)
         {
            return;
         }
         var _loc10_:UISkin = UIManager.getUISkin("line2");
         _loc10_.width = 170;
         _loc10_.x = 5;
         _loc10_.y = this.h;
         addChild(_loc10_);
         if(param1.max_sealLayer > 0)
         {
            _loc16_ = param2 ? Gem(param2).openSealNum : 0;
            _loc17_ = param1.max_sealLayer;
            _loc18_ = StringUtil.substitute(Globalization.getString("infoMc.61"),_loc16_,_loc17_);
            _loc19_ = StringFormatter.format({
               "item":param2,
               "temp":param1
            },StringFormatter.MODE_GEM_SEAL_LIST);
            this.h += this.addItem(_loc18_,5,this.h,TextFormatLib.format_0xFFF5CE_12px,ColorLib.purple).textHeight + 5;
            _loc20_ = _loc19_.split("|");
            _loc21_ = this.addItem(_loc20_[0],25,this.h,TextFormatLib.format_0xDE23AA_12px,0,false,4).textHeight;
            _loc22_ = new RichTextArea(35,_loc21_ + 10);
            _loc22_.textField.defaultTextFormat = TextFormatLib.format_0xfcff00_12px;
            _loc22_.configXML = <root>
										<icon iconUrl='miniStar' iconType="uiSkin" iconStr=":]"/>
									</root>;
            _loc22_.richText = _loc20_[1];
            _loc22_.x = 144;
            _loc22_.y = this.h;
            addChild(_loc22_);
            this.h += _loc21_ + 5;
            _loc23_ = UIManager.getUISkin("line2");
            _loc23_.width = 170;
            _loc23_.x = 5;
            _loc23_.y = this.h;
            this.h += 6;
            addChild(_loc23_);
         }
         if(Boolean(param2) && Gem(param2).printLv > 0)
         {
            _loc24_ = StringUtil.substitute(Globalization.getString("infoMc.83"),Gem(param2).printLv) + ":}";
            _loc25_ = new RichTextArea(100,30);
            _loc25_.textField.defaultTextFormat = TextFormatLib.format_0xfcff00_12px;
            _loc25_.configXML = <root>
										<icon iconUrl='state_print' iconType="uiSkin" iconStr=":}"/>
									</root>;
            _loc25_.richText = _loc24_;
            _loc25_.x = 5;
            _loc25_.y = this.h;
            addChild(_loc25_);
            this.h += _loc25_.textField.textHeight + 2;
            _loc26_ = "";
            _loc27_ = Gem(param2).gemPrintProperties;
            for(_loc28_ in _loc27_)
            {
               _loc30_ = AffixManager.creatAffix(int(_loc28_),_loc27_[_loc28_]);
               _loc26_ += "" + _loc30_.print() + "\n";
            }
            this.h += this.addItem(_loc26_,25,this.h,TextFormatLib.format_0xE15E07_12px).textHeight + 5;
            _loc29_ = UIManager.getUISkin("line2");
            _loc29_.width = 170;
            _loc29_.x = 5;
            _loc29_.y = this.h;
            this.h += 6;
            addChild(_loc29_);
         }
         var _loc11_:String = Globalization.getString("infoMc.1");
         var _loc12_:String = "";
         var _loc13_:int = 0;
         while(_loc13_ < _loc9_)
         {
            _loc12_ += "<font color=\'#E15E07\'>[" + EquipmentsType.getNameByType(_loc8_[_loc13_]) + "]</font>";
            if(_loc8_[_loc13_ + 1])
            {
               _loc12_ += "、";
            }
            _loc13_++;
         }
         this.h += this.addItem(StringUtil.substitute(_loc11_,_loc12_),5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showFish(param1:Template_Fish, param2:game.items.framework.items.Item) : void
      {
         this.h += 20;
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.26"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         if(param1.type == Fish.FISH_FEED)
         {
            this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.27"),param1.feedGetValue),50,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
         }
         else
         {
            this.h += this.addItem(Globalization.getString("infoMc.32"),50,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
         }
         this.addItem(Globalization.getString("infoMc.28"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.29"),param1.getNum),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         this.addItem(Globalization.getString("infoMc.30"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(this.formatTime(param1.ripeTime),75,this.h,TextFormatLib.format_0x00a8ff_12px).textHeight + 5;
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function showDress(param1:Template_Dress, param2:game.items.framework.items.Item) : void
      {
         var _loc4_:int = 0;
         var _loc27_:UISkin = null;
         var _loc28_:Array = null;
         var _loc29_:Array = null;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:Number = NaN;
         if(Boolean(param2) && FashionDress(param2)._reinforce_level > 0)
         {
            this.addItem("+" + FashionDress(param2)._reinforce_level,this.reinforce_levelX,5,TextFormatLib.red_14px);
         }
         this.h += 20;
         this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         this.h += this.addItem(Globalization.getString("infoMc.39"),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         this.addQualityInfo(param1.quality);
         this.addItem(Globalization.getString("infoMc.40"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         var _loc3_:int = int(param1.canDressHero.split(",").length);
         if(_loc3_ >= 6)
         {
            this.h += this.addItem(Globalization.getString("Globalization.159"),70,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         }
         else
         {
            this.h += this.addItem(FashionDress.getDressShowInfo(param1.canDressHero),70,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         }
         if(param2 == null)
         {
            _loc4_ = 0;
         }
         else
         {
            _loc4_ = FashionDress(param2)._reinforce_level;
         }
         var _loc5_:Array = param1.improveProperty.split(",");
         var _loc6_:Array = param1.grownUp.split(",");
         _loc3_ = int(_loc5_.length);
         var _loc7_:String = "";
         var _loc8_:String = "";
         var _loc9_:String = "";
         var _loc10_:Boolean = false;
         var _loc11_:String = "";
         var _loc12_:String = "";
         var _loc13_:String = "";
         var _loc14_:String = "";
         var _loc15_:String = "";
         var _loc16_:String = "";
         var _loc17_:String = "";
         var _loc18_:Boolean = false;
         var _loc19_:String = "";
         var _loc20_:String = "";
         var _loc21_:String = "";
         var _loc22_:String = "";
         var _loc23_:String = "";
         var _loc24_:String = "";
         var _loc25_:Boolean = false;
         var _loc26_:int = 0;
         while(_loc26_ < _loc3_)
         {
            _loc28_ = _loc5_[_loc26_].split("|");
            _loc29_ = _loc6_[_loc26_].split("|");
            switch(int(_loc28_[0]))
            {
               case AffixType.type1:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc17_ = int(_loc28_[1]) + int(_loc29_[1]) * _loc4_ + "";
                  }
                  else
                  {
                     _loc17_ = int(_loc28_[1]) + "";
                  }
                  break;
               case AffixType.type3:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc7_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 100 + "";
                  }
                  else
                  {
                     _loc7_ = int(_loc28_[1]) / 100 + "";
                  }
                  break;
               case AffixType.type43:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc7_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000 + "%";
                  }
                  else
                  {
                     _loc7_ = int(_loc28_[1]) / 10000 + "%";
                  }
                  break;
               case AffixType.type4:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc8_ += (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 100 + "";
                  }
                  else
                  {
                     _loc8_ += int(_loc28_[1]) / 100 + "";
                  }
                  break;
               case AffixType.type44:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc8_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000 + "%";
                  }
                  else
                  {
                     _loc8_ = int(_loc28_[1]) / 10000 + "%";
                  }
                  break;
               case AffixType.type5:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc9_ += (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 100;
                  }
                  else
                  {
                     _loc9_ += int(_loc28_[1]) / 100;
                  }
                  break;
               case AffixType.type45:
                  _loc10_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc9_ = (int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000 + "%";
                  }
                  else
                  {
                     _loc9_ = int(_loc28_[1]) / 10000 + "%";
                  }
                  break;
               case AffixType.type6:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc11_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc11_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type7:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc13_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc13_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type8:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc12_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc12_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type9:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc14_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc14_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type10:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc16_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc16_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type11:
                  _loc18_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc15_ += int(_loc28_[1]) + int(_loc29_[1]) * _loc4_;
                  }
                  else
                  {
                     _loc15_ += int(_loc28_[1]);
                  }
                  break;
               case AffixType.type35:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc19_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc19_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type36:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc22_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc22_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type37:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc21_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc21_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type38:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc24_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc24_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type39:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc20_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc20_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
                  break;
               case AffixType.type40:
                  _loc25_ = true;
                  if(_loc4_ > 0)
                  {
                     _loc23_ += NumberHelper.getNumberString((int(_loc28_[1]) + int(_loc29_[1]) * _loc4_) / 10000,this.FIX);
                  }
                  else
                  {
                     _loc23_ += NumberHelper.getNumberString(int(_loc28_[1]) / 10000,this.FIX);
                  }
            }
            _loc26_++;
         }
         if(_loc10_)
         {
            _loc27_ = UIManager.getUISkin("line2");
            _loc27_.width = 170;
            _loc27_.x = 5;
            _loc27_.y = this.h;
            this.h += 6;
            addChild(_loc27_);
            this.h += this.addItem(Globalization.getString("infoMc.41"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc7_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.36") + "<font color=\'#00ff00\'>+" + _loc7_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc8_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.38") + "<font color=\'#00ff00\'>+" + _loc8_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc9_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.37") + "<font color=\'#00ff00\'>+" + _loc9_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         if(_loc25_)
         {
            _loc27_ = UIManager.getUISkin("line2");
            _loc27_.width = 170;
            _loc27_.x = 5;
            _loc27_.y = this.h;
            this.h += 6;
            addChild(_loc27_);
            this.h += this.addItem(Globalization.getString("infoMc.42"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc30_ = this.h;
            _loc31_ = this.h;
            _loc30_ = _loc30_ + (this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc19_ + "</font>",20,_loc30_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc19_ != "" && (_loc30_);
            _loc30_ = _loc30_ + (this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc21_ + "</font>",20,_loc30_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc21_ != "" && (_loc30_);
            _loc30_ = _loc30_ + (this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc20_ + "</font>",20,_loc30_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc20_ != "" && (_loc30_);
            _loc32_ = _loc30_ == this.h ? 20 : 100;
            _loc31_ = _loc31_ + (this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc22_ + "</font>",_loc32_,_loc31_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc22_ != "" && (_loc31_);
            _loc31_ = _loc31_ + (this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc24_ + "</font>",_loc32_,_loc31_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc24_ != "" && (_loc31_);
            _loc31_ = _loc31_ + (this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc23_ + "</font>",_loc32_,_loc31_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc23_ != "" && (_loc31_);
            this.h = _loc30_ > _loc31_ ? _loc30_ : _loc31_;
         }
         if(_loc18_)
         {
            _loc27_ = UIManager.getUISkin("line2");
            _loc27_.width = 170;
            _loc27_.x = 5;
            _loc27_.y = this.h;
            this.h += 6;
            addChild(_loc27_);
            this.h += this.addItem(Globalization.getString("infoMc.43"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
            _loc33_ = this.h;
            _loc34_ = this.h;
            _loc33_ = _loc33_ + (this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc11_ + "</font>",20,_loc33_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc11_ != "" && (_loc33_);
            _loc33_ = _loc33_ + (this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc13_ + "</font>",20,_loc33_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc13_ != "" && (_loc33_);
            _loc33_ = _loc33_ + (this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc12_ + "</font>",20,_loc33_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc12_ != "" && (_loc33_);
            _loc35_ = _loc33_ == this.h ? 20 : 100;
            _loc34_ = _loc34_ + (this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc14_ + "</font>",_loc35_,_loc34_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc14_ != "" && (_loc34_);
            _loc34_ = _loc34_ + (this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc16_ + "</font>",_loc35_,_loc34_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc16_ != "" && (_loc34_);
            _loc34_ = _loc34_ + (this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc15_ + "</font>",_loc35_,_loc34_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc15_ != "" && (_loc34_);
            this.h = _loc33_ > _loc34_ ? _loc33_ : _loc34_;
            _loc17_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.51") + "<font color=\'#00ff00\'>+" + _loc17_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         _loc27_ = UIManager.getUISkin("line2");
         _loc27_.width = 170;
         _loc27_.x = 5;
         _loc27_.y = this.h;
         this.h += 6;
         addChild(_loc27_);
         this.h += this.addItem(param1.info,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true,0,true).textHeight + 5;
         this.w = 185;
         this.updateBG(this.w,this.h);
      }
      
      private function showElement(param1:Template_Element, param2:game.items.framework.items.Item) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:uint = 0;
         var _loc9_:int = 0;
         var _loc10_:IAffix = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc14_:int = 0;
         var _loc15_:String = null;
         var _loc16_:String = null;
         this.h += 20;
         this.addQualityInfo(param1.quality);
         if(param2)
         {
            this.addItem("[" + Globalization.getString("Globalization.17") + "]：",5,this.h,TextFormatLib.format_0xFFF5CE_12px);
            if(ElementItem(param2).level >= param1.max_lv)
            {
               this.h += this.addItem(Globalization.getString("infoMc.4"),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            }
            else
            {
               this.h += this.addItem(ElementItem(param2).levelExp.toString() + "/" + ElementItem(param2).getNextLevelNeedExp(),50,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            }
            this.addItem("[" + Globalization.dengji + "]：",5,this.h,TextFormatLib.format_0xFFF5CE_12px);
            this.h += this.addItem("Lv." + ElementItem(param2).level,50,this.h,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(param1.quality)).textHeight + 5;
         }
         this.addItem(Globalization.getString("infoMc.23"),5,this.h,TextFormatLib.format_0xFFF5CE_12px);
         var _loc3_:String = StringUtil.substitute(Globalization.getString("infoMc.24"),param1.lvLimit);
         _loc3_ = _loc3_ + StringUtil.substitute(Globalization.getString("infoMc.50"),param1.equip_needRebirthNum);
         param1.equip_needRebirthNum != Config.MAX_REBIRTHNUM && (_loc3_);
         this.h += this.addItem(_loc3_,50,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         if(param1.type != 0)
         {
            this.addItem(Globalization.getString("infoMc.22"),5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            this.h += this.addItem(getElementType(param1.type),50,this.h,TextFormatLib.format_0xFFF5CE_12px,ItemQualityInfo.getQualityColor(param1.quality)).textHeight + 5;
            _loc6_ = param2 ? ElementItem(param2).level : 1;
            if(param1.type != 7 && param1.type != 8)
            {
               this.h += this.addItem(Globalization.getString("infoMc.93"),5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
               _loc7_ = "";
               _loc8_ = 1;
               while(_loc8_ < param1.numProperties + 1)
               {
                  _loc9_ = param1["value" + _loc8_] + param1["lv_addValue_" + _loc8_] * (_loc6_ - 1);
                  _loc10_ = AffixManager.creatAffix(param1["property" + _loc8_],_loc9_);
                  _loc7_ += "" + _loc10_.print() + "\n";
                  _loc8_++;
               }
               this.h += this.addItem(_loc7_,25,this.h,TextFormatLib.format_0x00FF00_12px).textHeight + 5;
               if(param1.type == 1)
               {
                  this.h += this.addItem(Globalization.getString("infoMc.94"),5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
                  _loc11_ = int(param1.property_value[_loc6_ - 1]);
                  _loc12_ = NumberHelper.getNumberString(_loc11_ / 100,2);
                  _loc13_ = this.getElementInfo(param1.effectType,_loc12_);
                  this.h += this.addItem(_loc13_,5,this.h,TextFormatLib.format_0xE15E07_12px,0,true).textHeight + 5;
               }
            }
            else
            {
               this.h += this.addItem(Globalization.getString("infoMc.95"),5,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
               _loc14_ = int(param1.property_value[_loc6_ - 1]);
               _loc15_ = NumberHelper.getNumberString(_loc14_ / 100,2);
               _loc16_ = this.getElementInfo(param1.effectType,_loc15_);
               this.h += this.addItem(_loc16_,5,this.h,TextFormatLib.format_0xE15E07_12px,0,true).textHeight + 5;
            }
         }
         var _loc4_:UISkin = UIManager.getUISkin("line2");
         _loc4_.width = 170;
         _loc4_.x = 5;
         _loc4_.y = this.h;
         this.h += 6;
         addChild(_loc4_);
         var _loc5_:String = param1["info"];
         this.h += this.addItem(_loc5_,5,this.h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
      }
      
      private function getElementInfo(param1:int, param2:String) : String
      {
         switch(param1)
         {
            case 1:
               return StringUtil.substitute(Globalization.getString("infoMc.96"),param2);
            case 2:
               return StringUtil.substitute(Globalization.getString("infoMc.97"),param2);
            case 3:
               return StringUtil.substitute(Globalization.getString("infoMc.98"),param2);
            case 4:
               return StringUtil.substitute(Globalization.getString("infoMc.99"),param2);
            case 10:
               return StringUtil.substitute(Globalization.getString("infoMc.100"),param2);
            case 11:
               return StringUtil.substitute(Globalization.getString("infoMc.101"),param2);
            default:
               return "";
         }
      }
      
      private function formatTime(param1:Number) : String
      {
         var _loc2_:String = (param1 / 3600 >> 0).toString();
         param1 -= (param1 / 3600 >> 0) * 3600;
         var _loc3_:String = (param1 / 60 >> 0).toString();
         if(_loc3_.length < 2)
         {
            _loc3_ = "0" + _loc3_;
         }
         var _loc4_:String = (param1 % 60 >> 0).toString();
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         return StringUtil.substitute(Globalization.getString("infoMc.31"),_loc2_,_loc3_,_loc4_);
      }
      
      private function addItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         param4.leading = param7;
         var _loc10_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc10_.textColor = param5;
         }
         _loc10_.multiline = param6;
         _loc10_.wordWrap = param6;
         _loc10_.selectable = false;
         if(param6)
         {
            _loc10_.width = param8 ? param9 - 5 : param9 - 10;
         }
         _loc10_.htmlText = param1;
         addChild(_loc10_);
         _loc10_.x = param2;
         _loc10_.y = param3;
         _loc10_.height = _loc10_.textHeight;
         return _loc10_;
      }
      
      private function showGiftEffect(param1:String, param2:int, param3:int) : DisplayObject
      {
         var _loc4_:DisplayObject = null;
         if(param1.indexOf("SSSS") != -1)
         {
            _loc4_ = AssetManager.getMc(param1);
            _loc4_.x = param2 + 10;
            _loc4_.y = param3 + 8;
         }
         else
         {
            _loc4_ = UIManager.getUISkin(param1);
            _loc4_.x = param2;
            _loc4_.y = param3;
         }
         return _loc4_;
      }
      
      public function setPoint(param1:Point, param2:Number) : void
      {
         if(param1.x + _infoMC.width > Core.stgW)
         {
            param1.x = param1.x - _infoMC.width - param2;
         }
         if(param1.y + _infoMC.height > Core.stgH)
         {
            param1.y = param1.y - _infoMC.height + param2;
            if(param1.y < 0)
            {
               param1.y = 10;
            }
         }
         this.x = param1.x;
         this.y = param1.y;
      }
      
      public function setPointMcs(param1:Point, param2:Number) : void
      {
         if(param1.x + this.width > Core.stgW)
         {
            param1.x = param1.x - this.width - param2;
         }
         if(param1.y + this.height > Core.stgH)
         {
            param1.y = param1.y - this.height + param2;
            if(param1.y < 0)
            {
               param1.y = 10;
            }
         }
         this.x = param1.x;
         this.y = param1.y;
      }
      
      override public function get width() : Number
      {
         return this._bgSkin.width;
      }
   }
}

