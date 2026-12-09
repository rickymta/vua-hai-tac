package game.modules.pointExchange.view.mc
{
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ExchangeItem extends UISprite
   {
      
      public var itemSlot:Slot;
      
      private var _slotTemp:SlotTemplete;
      
      private var _itemName:Label;
      
      private var _integral:Label;
      
      private var _level:Label;
      
      private var _prestige:Label;
      
      private var _split:UISkin;
      
      public var exchangeBtn:Button;
      
      private var _exchangeId:int;
      
      private var isSweepB:Boolean;
      
      public function ExchangeItem(param1:Boolean = false)
      {
         super();
         this.isSweepB = param1;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:UISkin = null;
         var _loc1_:UISkin = UIManager.getUISkin("bg_hero_normal");
         this.addChild(_loc1_);
         if(this.isSweepB)
         {
            _loc2_ = UIManager.getUISkin("unionShopItemBorder");
         }
         else
         {
            _loc2_ = UIManager.getUISkin("honourBorder");
         }
         this.addChild(_loc2_);
         this.itemSlot = new Slot();
         this.itemSlot.x = 9;
         this.itemSlot.y = 11;
         this.addChild(this.itemSlot);
         this._slotTemp = new SlotTemplete();
         this._itemName = new Label("",TextFormatLib.format_0xffb932_12px);
         this._itemName.x = 66;
         this._itemName.y = 9;
         this.addChild(this._itemName);
         this._integral = new Label("",TextFormatLib.format_0xffb932_12px);
         this._integral.x = 66;
         this._integral.y = 28;
         this.addChild(this._integral);
         this._level = new Label("",TextFormatLib.format_0xffb932_12px);
         this._level.x = 66;
         this._level.y = 47;
         this.addChild(this._level);
         this._prestige = new Label("",TextFormatLib.format_0xffb932_12px);
         this._prestige.x = 66;
         this._prestige.y = 66;
         this.addChild(this._prestige);
         this._split = UIManager.getUISkin("line2");
         this._split.width = 186;
         this._split.x = 3;
         this.addChild(this._split);
         if(this.isSweepB)
         {
            _loc1_.setSize(170,70);
            _loc1_.y = 5;
            _loc2_.setSize(180,80);
            _loc2_.x = -5;
            this._split.y = 58;
            this._split.visible = false;
            this.exchangeBtn = new Button(Globalization.getString("equipmentExchange.5"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
            this.exchangeBtn.setTextOffset(0,-1);
            this.exchangeBtn.x = 64;
            this.exchangeBtn.y = this._split.y - 10;
            this._level.visible = false;
            this._prestige.visible = false;
         }
         else
         {
            _loc1_.setSize(193,128);
            _loc1_.y = 0;
            _loc2_.setSize(193,128);
            _loc2_.x = 0;
            this._split.y = 88;
            this._split.visible = true;
            this.exchangeBtn = new Button(Globalization.getString("equipmentExchange.5"),null,64,UIManager.getMultiUISkin("button_big"));
            this.exchangeBtn.x = 64;
            this.exchangeBtn.y = 93;
            this._level.visible = true;
            this._prestige.visible = true;
         }
         this.addChild(this.exchangeBtn);
      }
      
      private function setPointLabelByType(param1:String, param2:Number, param3:int = 0, param4:int = 0) : void
      {
         switch(param1)
         {
            case ExchangeConfig.BLOOD_STAR_SHOP:
               this._integral.htmlText = StringUtil.substitute(Globalization.getString("activity.100"),param2);
               break;
            case ExchangeConfig.CARD_SHOP:
               this._integral.htmlText = StringUtil.substitute(Globalization.getString("activity.79"),param2);
               break;
            case ExchangeConfig.WORLD_TREE_SHOP:
               if(param3 == 0)
               {
                  this._integral.htmlText = StringUtil.substitute(Globalization.getString("activity.88"),param2);
               }
               else
               {
                  this._integral.htmlText = StringUtil.substitute(Globalization.getString("composite.12"),param4);
               }
               break;
            case ExchangeConfig.BOAT_BATTLE_SHOP:
               this._integral.htmlText = StringUtil.substitute(Globalization.getString("activity.110"),param2);
               break;
            case ExchangeConfig.PIRATE_ARENA_SHOP:
               this._integral.htmlText = StringUtil.substitute(Globalization.getString("activity.115"),param2);
               break;
            case ExchangeConfig.SWEEPSTAKE_SHOP:
               this._integral.htmlText = StringUtil.substitute(Globalization.getString("sweepStakes.3"),param2);
               break;
            default:
               this._integral.htmlText = StringUtil.substitute(Globalization.getString("activity.100"),param2);
         }
      }
      
      public function setExchangeData(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:String = null, param8:int = 0, param9:int = 0) : void
      {
         this._exchangeId = param1;
         this._slotTemp.tempID = param2;
         this.itemSlot.setItem(this._slotTemp,false,false,false,false);
         if(param3 <= 1)
         {
            this.itemSlot._itemNum_txt.text = "";
         }
         else
         {
            this.itemSlot._itemNum_txt.text = String(param3);
         }
         var _loc10_:IBasicInterface = ItemManager.getInstance().getItemTemplate(String(param2)) as IBasicInterface;
         var _loc11_:String = _loc10_.name;
         var _loc12_:int = _loc10_.quality;
         var _loc13_:String = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc12_));
         this._itemName.htmlText = StringUtil.substitute(Globalization.getString("activity.62"),_loc11_,_loc13_);
         this.setPointLabelByType(param7,param4,param8,param9);
         if(param5 <= 1)
         {
            this._level.htmlText = StringUtil.substitute(Globalization.getString("activity.51"),Globalization.getString("user.8"));
         }
         else
         {
            this._level.htmlText = StringUtil.substitute(Globalization.getString("activity.51"),param5);
         }
         if(param6 == 0)
         {
            this._prestige.htmlText = StringUtil.substitute(Globalization.getString("activity.52"),Globalization.getString("user.8"));
         }
         else
         {
            this._prestige.htmlText = StringUtil.substitute(Globalization.getString("activity.52"),param6);
         }
      }
      
      public function get exchangeId() : int
      {
         return this._exchangeId;
      }
   }
}

