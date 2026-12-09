package answerActivity.view
{
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.manager.XmlManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.PrizeSlot;
   import util.ChineseString;
   import util.Globalization;
   
   public class AwardItemContent extends UISprite
   {
      
      private var box:UIBox;
      
      private var MAX_SHOW_NUM:int = 12;
      
      private var itemArr:Array = [];
      
      private var spCon:UISprite;
      
      public var itemScroll:ScrollPane;
      
      public function AwardItemContent()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.spCon = new UISprite();
         this.itemScroll = new ScrollPane(500,100);
         this.itemScroll.x = 10;
         this.itemScroll.y = 0;
         addChild(this.itemScroll);
         this.itemScroll.addToPane(this.spCon);
      }
      
      public function setData() : void
      {
         var _loc4_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:PrizeSlot = null;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:String = null;
         var _loc13_:Object = null;
         this.itemArr = [];
         var _loc1_:String = XmlManager.answerAct.children()[0].attribute("preview");
         var _loc2_:Array = _loc1_.split("|");
         var _loc3_:int = int(_loc2_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this.getItemInfo(int(_loc2_[_loc5_]));
            this.itemArr.push(_loc4_);
            _loc5_++;
         }
         var _loc6_:int = 0;
         var _loc7_:int = 10;
         while(_loc6_ < _loc3_)
         {
            _loc9_ = new PrizeSlot();
            _loc10_ = int(this.itemArr[_loc6_].dqulaity);
            _loc11_ = String(this.itemArr[_loc6_].dnum);
            _loc12_ = this.itemArr[_loc6_].dicon;
            _loc13_ = this.itemArr[_loc6_].dtips;
            _loc9_.setDataLuckyLottery(_loc10_,_loc11_,_loc12_,_loc13_);
            this.spCon.addChild(_loc9_);
            if(_loc6_ != 0 && _loc6_ % 8 == 0)
            {
               _loc7_ += 50;
               _loc8_ = 0;
            }
            else if(_loc6_ == 0)
            {
               _loc8_ = 0;
            }
            else
            {
               _loc8_ += 60;
            }
            _loc9_.x = _loc8_;
            _loc9_.y = _loc7_;
            _loc6_++;
         }
      }
      
      private function getItemInfo(param1:int) : Object
      {
         var obj:Object = null;
         var txt:String = null;
         var numStr:String = null;
         var userLv:int = 0;
         var belly:String = null;
         var experience:String = null;
         var prestige:String = null;
         var gold:String = null;
         var execution:String = null;
         var elementStone:String = null;
         var energyStone:String = null;
         var item:String = null;
         var bellyNum:int = 0;
         var expNum:int = 0;
         var itemArr:Array = null;
         var itemId:String = null;
         var itemNum:int = 0;
         var itema:* = undefined;
         var prizeId:int = param1;
         obj = new Object();
         txt = "";
         userLv = int(MainData.getInstance().groupData.roleModle.level);
         belly = XmlManager.answerPrize.children().(@id == prizeId).attribute("belly");
         experience = XmlManager.answerPrize.children().(@id == prizeId).attribute("experience");
         prestige = XmlManager.answerPrize.children().(@id == prizeId).attribute("prestige");
         gold = XmlManager.answerPrize.children().(@id == prizeId).attribute("gold");
         execution = XmlManager.answerPrize.children().(@id == prizeId).attribute("execution");
         elementStone = XmlManager.answerPrize.children().(@id == prizeId).attribute("elementStone");
         energyStone = XmlManager.answerPrize.children().(@id == prizeId).attribute("energyStone");
         item = XmlManager.answerPrize.children().(@id == prizeId).attribute("item");
         if(belly != "")
         {
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            bellyNum = int(belly) * userLv;
            numStr = ChineseString.desNumbyScale(bellyNum,1,2);
            obj.dnum = numStr;
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = int(belly) + Globalization.getString("answerAct.5");
         }
         if(experience != "")
         {
            txt = int(experience) + Globalization.getString("Globalization.13");
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            expNum = int(experience) * userLv;
            numStr = ChineseString.desNumbyScale(expNum,1,2);
            obj.dnum = numStr;
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = txt + Globalization.getString("answerAct.6");
         }
         if(prestige != "")
         {
            txt = int(prestige) + Globalization.getString("Globalization.14");
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            obj.dnum = int(prestige);
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = txt;
         }
         if(gold != "")
         {
            txt = int(gold) + Globalization.getString("Globalization.171");
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            obj.dnum = int(gold);
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = txt;
         }
         if(execution != "")
         {
            txt = int(execution) + Globalization.getString("Globalization.xingdongli");
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            obj.dnum = int(execution);
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = txt;
         }
         if(elementStone != "")
         {
            txt = int(elementStone) + Globalization.getString("split.24");
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            obj.dnum = int(elementStone);
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = txt;
         }
         if(energyStone != "")
         {
            txt = int(energyStone) + Globalization.getString("split.25");
            obj.dqulaity = int(XmlManager.answerPrize.children().(@id == prizeId).attribute("level"));
            obj.dnum = int(energyStone);
            obj.dicon = String(XmlManager.answerPrize.children().(@id == prizeId).attribute("resource"));
            obj.dtips = txt;
         }
         if(item != "")
         {
            itemArr = item.split("|");
            itemId = itemArr[0];
            itemNum = int(itemArr[1]);
            itema = ItemManager.getInstance().getItemTemplate(itemId);
            txt = itema.name;
            obj.dqulaity = itema.quality;
            obj.dnum = itemNum;
            obj.dicon = "bitmaps/" + itema.itemSmall;
            obj.dtips = itema;
         }
         return obj;
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.itemScroll.dispose();
      }
   }
}

