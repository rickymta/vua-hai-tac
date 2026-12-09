package mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.WindowModel;
   import mx.resources.ResourceManager;
   
   public class HolidayCardWin extends WindowModel
   {
      
      public static const NAME:String = "HolidayCardWin";
      
      public static const MAXCOUNT:int = 5;
      
      private var cardList:Array;
      
      private var cardfrontList:Array;
      
      private var slotList:Array;
      
      private var textList:Array;
      
      private var numList:Array;
      
      private var tarIndex:int;
      
      private var countLab:Label;
      
      private var continueBtn:Button;
      
      private var canClick:Boolean = true;
      
      private var textSK:UISkin;
      
      private var rewardInfo:Object;
      
      private var _count:int;
      
      public function HolidayCardWin()
      {
         var _loc9_:UISprite = null;
         var _loc10_:UISkin = null;
         var _loc11_:UISprite = null;
         var _loc12_:UISkin = null;
         var _loc13_:TextFormat = null;
         var _loc14_:Label = null;
         var _loc15_:Label = null;
         var _loc16_:Slot = null;
         super();
         this.isLive = true;
         this.allowDrag = false;
         var _loc1_:UISkin = UIManager.getUISkin("holiday_BG");
         _loc1_.width = 1260;
         _loc1_.height = 350;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("holiday_Title");
         _loc2_.x = (this.width - _loc2_.width) / 2;
         _loc2_.y = 15;
         this.addChild(_loc2_);
         this.cardList = [];
         this.cardfrontList = [];
         this.textList = [];
         this.numList = [];
         this.slotList = [];
         var _loc3_:int = 130;
         var _loc4_:int = 60;
         var _loc5_:int = 210;
         var _loc6_:int = 0;
         while(_loc6_ < MAXCOUNT)
         {
            _loc9_ = new UISprite();
            _loc10_ = UIManager.getUISkin("card_reverse");
            _loc9_.addChild(_loc10_);
            _loc9_.x = _loc3_ + _loc6_ * _loc5_;
            _loc9_.y = _loc4_;
            _loc9_.buttonMode = true;
            _loc9_.addEventListener(MouseEvent.CLICK,this.onCardUIClickHandler);
            this.addChild(_loc9_);
            _loc11_ = new UISprite();
            _loc11_.x = _loc3_ + _loc6_ * _loc5_;
            _loc11_.y = _loc4_;
            _loc12_ = UIManager.getUISkin("card_front");
            _loc11_.addChild(_loc12_);
            _loc11_.visible = false;
            this.addChild(_loc11_);
            _loc13_ = TextFormatLib.format_0xffb932_12px_center;
            _loc13_.leading = 5;
            _loc14_ = new Label("",_loc13_,[FilterLib.glow_0x272727],false);
            _loc14_.x = _loc3_ + _loc6_ * _loc5_ + 28;
            _loc14_.y = _loc4_ + 55;
            _loc14_.visible = false;
            _loc14_.width = 105;
            _loc14_.height = 96;
            _loc13_.leading = 0;
            this.addChild(_loc14_);
            _loc15_ = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
            _loc15_.x = _loc3_ + _loc6_ * _loc5_ + 110;
            _loc15_.y = _loc4_ + 180;
            _loc15_.visible = false;
            this.addChild(_loc15_);
            _loc16_ = new Slot();
            _loc16_.x = _loc3_ + _loc6_ * _loc5_ + 55;
            _loc16_.y = _loc4_ + 150;
            _loc16_.visible = false;
            this.addChild(_loc16_);
            this.cardList[_loc6_] = _loc9_;
            this.cardfrontList[_loc6_] = _loc11_;
            this.slotList[_loc6_] = _loc16_;
            this.textList[_loc6_] = _loc14_;
            this.numList[_loc6_] = _loc15_;
            _loc6_ += 1;
         }
         this.continueBtn = new Button(ResourceManager.getInstance().getString("Globalization","Holiday.5"),null,75,UIManager.getMultiUISkin("button_big"));
         this.continueBtn.x = 510;
         this.continueBtn.y = 310;
         this.continueBtn.addEventListener(MouseEvent.CLICK,this.onContinueBtnHandler);
         this.addChild(this.continueBtn);
         var _loc7_:Button = new Button(ResourceManager.getInstance().getString("Globalization","Holiday.6"),null,75,UIManager.getMultiUISkin("button_big"));
         _loc7_.x = 670;
         _loc7_.y = 310;
         _loc7_.addEventListener(MouseEvent.CLICK,this.onReturnBtnClickHandler);
         this.addChild(_loc7_);
         var _loc8_:Label = new Label(ResourceManager.getInstance().getString("Globalization","Holiday.7"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc8_.x = 563;
         _loc8_.y = 283;
         this.addChild(_loc8_);
         this.countLab = new Label("20",TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         this.countLab.x = 665;
         this.countLab.y = 283;
         this.addChild(this.countLab);
         this.textSK = UIManager.getUISkin("holiday_huode");
         this.textSK.visible = false;
         this.addChild(this.textSK);
      }
      
      private function onReturnBtnClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function onCardUIClickHandler(param1:MouseEvent) : void
      {
         if(this.canClick)
         {
            this.tarIndex = this.cardList.indexOf(param1.currentTarget);
            if(this.tarIndex != -1)
            {
               if(this._count < 1)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":ResourceManager.getInstance().getString("Globalization","Holiday.2"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.HOLIDAY_FLOPCARDS,this.tarIndex);
            }
            this.canClick = false;
         }
      }
      
      private function getReward(param1:int) : String
      {
         var xml:XML = null;
         var str:String = null;
         var index:int = param1;
         xml = XmlManager.huoodngjiangli.jierihuodong_jiangli.(@id == rewardInfo.cardsInfo[index].cardId)[0];
         str = "";
         if(xml.@belly != "")
         {
            str += ResourceManager.getInstance().getString("Globalization","Holiday.9",[int(xml.@belly) * MainData.getInstance().groupData.roleModle.level]);
         }
         if(xml.@experience != "")
         {
            str += ResourceManager.getInstance().getString("Globalization","Holiday.10",[int(xml.@experience) * MainData.getInstance().groupData.roleModle.level]);
         }
         if(xml.@gold != "")
         {
            str += ResourceManager.getInstance().getString("Globalization","Holiday.11",[xml.@gold]);
         }
         if(xml.@execution != "")
         {
            str += ResourceManager.getInstance().getString("Globalization","Holiday.12",[xml.@execution]);
         }
         if(xml.@prestige != "")
         {
            str += ResourceManager.getInstance().getString("Globalization","Holiday.13",[xml.@prestige]);
         }
         return str;
      }
      
      public function setCardInfo(param1:Object) : void
      {
         var xml:XML;
         var str:String = null;
         var slotItem:SlotTemplete = null;
         var obj:Object = param1;
         this.rewardInfo = obj;
         (this.cardList[this.tarIndex] as UISprite).visible = false;
         (this.cardfrontList[this.tarIndex] as UISprite).visible = true;
         (this.textList[this.tarIndex] as Label).visible = true;
         (this.slotList[this.tarIndex] as Slot).visible = true;
         (this.numList[this.tarIndex] as Label).visible = true;
         this.textSK.visible = true;
         this.textSK.x = (this.cardList[this.tarIndex] as UISprite).x + 23;
         this.textSK.y = (this.cardList[this.tarIndex] as UISprite).y + 23;
         if(int(obj.cardsInfo[this.tarIndex].item_template_id) != 0)
         {
            slotItem = new SlotTemplete();
            slotItem.tempID = obj.cardsInfo[this.tarIndex].item_template_id;
            (this.slotList[this.tarIndex] as Slot).visible = true;
            (this.slotList[this.tarIndex] as Slot).setItem(slotItem,false,false,false,true);
            (this.numList[this.tarIndex] as Label).visible = true;
            (this.numList[this.tarIndex] as Label).text = "*" + this.rewardInfo.cardsInfo[this.tarIndex].item_num;
         }
         else
         {
            (this.slotList[this.tarIndex] as Slot).visible = false;
            (this.numList[this.tarIndex] as Label).visible = false;
         }
         xml = XmlManager.huoodngjiangli.jierihuodong_jiangli.(@id == obj.cardsInfo[tarIndex].cardId)[0];
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(xml.@belly) * MainData.getInstance().groupData.roleModle.level;
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(xml.@experience) * MainData.getInstance().groupData.roleModle.level;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(xml.@gold);
         MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(xml.@execution);
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(xml.@prestige);
         str = this.getReward(this.tarIndex);
         (this.textList[this.tarIndex] as Label).htmlText = str;
         setTimeout(this.play,1000);
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":str,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
      
      private function play() : void
      {
         var _loc2_:SlotTemplete = null;
         this.canClick = true;
         var _loc1_:int = 0;
         while(_loc1_ < MAXCOUNT)
         {
            if(this.tarIndex != _loc1_)
            {
               (this.cardList[_loc1_] as UISprite).visible = false;
               (this.cardfrontList[_loc1_] as UISprite).visible = true;
               (this.textList[_loc1_] as Label).visible = true;
               (this.textList[_loc1_] as Label).htmlText = this.getReward(_loc1_);
               if(int(this.rewardInfo.cardsInfo[_loc1_].item_template_id) != 0)
               {
                  (this.slotList[_loc1_] as Slot).visible = true;
                  _loc2_ = new SlotTemplete();
                  _loc2_.tempID = this.rewardInfo.cardsInfo[_loc1_].item_template_id;
                  (this.slotList[_loc1_] as Slot).setItem(_loc2_,false,false,false,true);
                  (this.numList[_loc1_] as Label).visible = true;
                  (this.numList[_loc1_] as Label).text = "*" + this.rewardInfo.cardsInfo[_loc1_].item_num;
               }
               else
               {
                  (this.slotList[_loc1_] as Slot).visible = false;
                  (this.numList[_loc1_] as Label).visible = false;
               }
            }
            _loc1_ += 1;
         }
         this.continueBtn.enabled = true;
      }
      
      private function onContinueBtnHandler(param1:MouseEvent) : void
      {
         this.resetUI();
         if(this._count < 1)
         {
            this.continueBtn.enabled = false;
         }
      }
      
      public function setCount(param1:int) : void
      {
         this.countLab.text = "" + param1;
         this._count = param1;
      }
      
      public function resetUI() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < MAXCOUNT)
         {
            (this.cardList[_loc1_] as UISprite).visible = true;
            (this.cardfrontList[_loc1_] as UISprite).visible = false;
            (this.textList[_loc1_] as Label).visible = false;
            (this.textList[_loc1_] as Label).htmlText = "";
            (this.slotList[_loc1_] as Slot).visible = false;
            (this.slotList[_loc1_] as Slot).setItem(null,false,false,false,true);
            (this.numList[_loc1_] as Label).visible = false;
            (this.numList[_loc1_] as Label).text = "";
            _loc1_ += 1;
         }
         this.canClick = true;
         this.continueBtn.enabled = false;
         this.textSK.visible = false;
      }
   }
}

