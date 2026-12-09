package warena.MVC.view.component.prize
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.ChineseString;
   
   public class ArenaPrizeSlot extends UISprite
   {
      
      private var pos:UISprite;
      
      private var _slot:Icon;
      
      private var bg:UISkin;
      
      private var maskBg:UISkin;
      
      private var _itemTemp:IBasicInterface;
      
      private var txt_num:Label;
      
      public function ArenaPrizeSlot()
      {
         super();
         this.createUI();
      }
      
      private function createUI() : void
      {
         this.bg = UIManager.getUISkin("slot_bg");
         this.bg.x = 0;
         this.bg.y = 0;
         addChild(this.bg);
         this.pos = new UISprite();
         this.pos.x = 0;
         this.pos.y = 0;
         addChild(this.pos);
         this._slot = new Icon();
         this._slot.x = 0;
         this._slot.y = 0;
         addChild(this._slot);
         this.maskBg = UIManager.getUISkin("slot_mask");
         this.maskBg.x = 0;
         this.maskBg.y = 0;
         addChild(this.maskBg);
         this.txt_num = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_num.autoSize = "right";
         this.txt_num.x = 0;
         this.txt_num.y = 30;
         this.txt_num.width = 48;
         this.txt_num.mouseEnabled = false;
         addChild(this.txt_num);
      }
      
      public function setDataLuckyLottery(param1:int, param2:String, param3:String, param4:Object) : void
      {
         this._itemTemp = null;
         this.pos.clearAllChild(this.pos);
         removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         this._slot.unSetToolTip();
         this.pos.addChild(Slot.getQualityBorder(param1));
         this.txt_num.text = param2;
         if(param4 is IBasicInterface)
         {
            this._slot.setData(param3);
            this._itemTemp = param4 as IBasicInterface;
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
         else
         {
            this._slot.setData(UIManager.getUISkin(param3));
            if(String(param4) != "")
            {
               this._slot.setToolTip(String(param4),UISprite.RIGHT_MIDDLE);
            }
         }
      }
      
      public function setStridePrizeData(param1:int, param2:String, param3:int, param4:int, param5:String = "", param6:int = 0) : void
      {
         var _loc8_:String = null;
         var _loc9_:IBasicInterface = null;
         this._itemTemp = null;
         this.pos.clearAllChild(this.pos);
         removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         this._slot.unSetToolTip();
         var _loc7_:Object = OnLineRewardManager.getRewardInfoByType(param2,param3,param6);
         if(_loc7_ != null)
         {
            this.pos.addChild(Slot.getQualityBorder(param1));
            this.txt_num.text = Boolean(param4) && Boolean(param3) ? this.getValue(param4) : "";
            this._slot.setData(_loc7_.img);
            _loc8_ = param5;
            _loc8_ != "" && param3 && this._slot.setToolTip(_loc8_,UISprite.RIGHT_MIDDLE);
         }
         if(param2 == "reward_items")
         {
            this.txt_num.text = param3 > 1 && Boolean(param3) ? String(param3) : "";
            _loc9_ = ItemManager.getInstance().getItemTemplate(param4.toString());
            this._slot.setData(UrlManager.getItemImgUrl(_loc9_.itemSmall));
            this._itemTemp = _loc9_;
            this.pos.addChild(Slot.getQualityBorder(this._itemTemp.quality));
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:Boolean = true) : void
      {
         var _loc10_:IBasicInterface = null;
         this._itemTemp = null;
         this.pos.clearAllChild(this.pos);
         removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         this._slot.unSetToolTip();
         var _loc5_:int = int(XmlManager.giftPrize[param1].attribute("type_" + param2));
         var _loc6_:String = XmlManager.giftPrize[param1].attribute("value_" + param2);
         var _loc7_:String = OnLineRewardManager.getRewardTips(param1,param2);
         var _loc8_:Number = Number(OnLineRewardManager.getRewardValue(param1,param2,param3));
         var _loc9_:int = int(OnLineRewardManager.getRewardQuility(param1,param2));
         (_loc9_) && this.pos.addChild(Slot.getQualityBorder(_loc9_));
         this.txt_num.text = Boolean(_loc8_) && param4 ? this.getValue(_loc8_) : "";
         this._slot.setData(OnLineRewardManager.getRewardImg(param1,param2));
         _loc7_ != "" && param4 && this._slot.setToolTip(_loc7_,UISprite.RIGHT_MIDDLE);
         if(_loc5_ == 5 || _loc5_ == 20)
         {
            if(_loc5_ == 20)
            {
               _loc6_ = _loc6_.split("|")[0];
            }
            _loc10_ = ItemManager.getInstance().getItemTemplate(_loc6_);
            this._itemTemp = _loc10_;
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
      
      public function setDataByObject(param1:Object, param2:Boolean = true) : void
      {
         var _loc6_:IBasicInterface = null;
         this._itemTemp = null;
         this.pos.clearAllChild(this.pos);
         removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         this._slot.unSetToolTip();
         var _loc3_:String = param1.tips;
         var _loc4_:Number = Number(param1.num);
         var _loc5_:int = int(param1.quality);
         (_loc5_) && this.pos.addChild(Slot.getQualityBorder(_loc5_));
         this.txt_num.text = _loc4_ > 1 && param2 ? this.getValue(_loc4_) : "";
         this._slot.setData(param1.img);
         _loc3_ != "" && param2 && this._slot.setToolTip(_loc3_,UISprite.RIGHT_MIDDLE);
         if(param1.hasOwnProperty("itemTempID"))
         {
            _loc6_ = ItemManager.getInstance().getItemTemplate(param1.itemTempID);
            this._itemTemp = _loc6_;
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
      
      private function getValue(param1:Number) : String
      {
         return ChineseString.desNumbyScale(param1,1,2);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Point = null;
         if(this._itemTemp != null)
         {
            if(this._itemTemp is ITreasureInterface && Template_Treasure(this._itemTemp).suit_id > 0)
            {
               IconInfoMC.setContrastObjectContent([{
                  "txt":"",
                  "temp":this._itemTemp,
                  "item":null
               },{
                  "txt":"",
                  "temp":this._itemTemp,
                  "item":null,
                  "append":true
               }]);
               _loc2_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
               _loc2_ = this.parent.localToGlobal(_loc2_);
               _loc2_.x += this.width;
               IconInfoMC.showInfoMcs(_loc2_,this.width);
            }
            else
            {
               IconInfoMC.setContent(this._itemTemp);
               _loc3_ = parent.localToGlobal(new Point(this.x + 48,this.y));
               IconInfoMC.show(_loc3_,48);
            }
         }
      }
   }
}

