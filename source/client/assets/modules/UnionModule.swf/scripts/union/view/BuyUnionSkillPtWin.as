package union.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BuyUnionSkillPtWin extends PopUpWindow
   {
      
      public static const NAME:String = "BuyUnionSkillPtWin";
      
      private var bellyPtNumLb:Label;
      
      private var goldPtNumLb:Label;
      
      private var goldMorePtNumLb:Label;
      
      private var fastGoldPtNumLb:Label;
      
      private var bellyCostLb:Label;
      
      private var goldCostLb:Label;
      
      private var goldCostMoreLb:Label;
      
      private var fastGoldCostLb:Label;
      
      private var bellyBtn:Button;
      
      private var goldBtn:Button;
      
      private var goldMoreBtn:Button;
      
      private var fastGoldBtn:Button;
      
      private var expLb:Label;
      
      private var leftBuyLb:Label;
      
      private var needBellyNum:int;
      
      private var needGoldNum:int;
      
      private var needGoldMoreNum:int;
      
      private var fastNeedGoldNum:int;
      
      private var buyBellyNum:int;
      
      private var buyGoldNum:int;
      
      private var buyGoldMoreNum:int;
      
      private var fastBuyGoldNum:int;
      
      public var leftNum:int;
      
      private var curX:int = 13;
      
      public function BuyUnionSkillPtWin(param1:int)
      {
         var _loc14_:UISkin = null;
         super(465,255);
         this.leftNum = param1;
         setTitleImageData(AssetManager.getImgData("buyUnionPtTitle"),-20);
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc2_.width = 430;
         _loc2_.height = 165;
         _loc2_.y = 35;
         _loc2_.x = 15;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("buyUnionPtBellyIcon");
         _loc3_.x = 30;
         _loc3_.y = 72;
         addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc4_.x = _loc3_.x + 35 - this.curX;
         _loc4_.y = _loc3_.y + 38;
         _loc4_.width = 45;
         _loc4_.height = 23;
         addChild(_loc4_);
         this.bellyPtNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.bellyPtNumLb.x = _loc4_.x + 5;
         this.bellyPtNumLb.y = _loc4_.y + 2;
         addChild(this.bellyPtNumLb);
         this.bellyBtn = new Button(Globalization.getString("AstrolabeBuyStone.5"),null,80,UIManager.getMultiUISkin("button_big"));
         this.bellyBtn.x = _loc3_.x;
         this.bellyBtn.y = _loc4_.y + 23;
         addChild(this.bellyBtn);
         var _loc5_:UISkin = UIManager.getUISkin("buyUnionPtGoldIcon");
         _loc5_.x = 130;
         _loc5_.y = 70;
         addChild(_loc5_);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc6_.x = _loc5_.x + 40 - this.curX;
         _loc6_.y = _loc3_.y + 38;
         _loc6_.width = 45;
         _loc6_.height = 23;
         addChild(_loc6_);
         this.goldPtNumLb = new Label("125",TextFormatLib.format_0xffed89_12px);
         this.goldPtNumLb.x = _loc6_.x + 5;
         this.goldPtNumLb.y = _loc6_.y + 2;
         addChild(this.goldPtNumLb);
         this.goldBtn = new Button(Globalization.getString("AstrolabeBuyStone.6"),null,80,UIManager.getMultiUISkin("button_big"));
         this.goldBtn.x = _loc5_.x + 8;
         this.goldBtn.y = _loc4_.y + 23;
         addChild(this.goldBtn);
         var _loc7_:UISkin = UIManager.getUISkin("buyUnionPtGoldBigIcon");
         _loc7_.x = 228;
         _loc7_.y = 48;
         addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc8_.x = _loc7_.x + 40 - this.curX;
         _loc8_.y = _loc3_.y + 38;
         _loc8_.width = 45;
         _loc8_.height = 23;
         addChild(_loc8_);
         this.goldMorePtNumLb = new Label("500",TextFormatLib.format_0xffed89_12px);
         this.goldMorePtNumLb.x = _loc8_.x + 5;
         this.goldMorePtNumLb.y = _loc8_.y + 2;
         addChild(this.goldMorePtNumLb);
         this.goldMoreBtn = new Button(Globalization.getString("AstrolabeBuyStone.7"),null,80,UIManager.getMultiUISkin("button_big"));
         this.goldMoreBtn.x = _loc7_.x + 10;
         this.goldMoreBtn.y = _loc4_.y + 23;
         addChild(this.goldMoreBtn);
         var _loc9_:UISkin = UIManager.getUISkin("fastGoldBuyIcon");
         _loc9_.x = 333;
         _loc9_.y = 48;
         addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc10_.x = _loc9_.x + 40 - this.curX;
         _loc10_.y = _loc3_.y + 38;
         _loc10_.width = 45;
         _loc10_.height = 23;
         addChild(_loc10_);
         this.fastGoldPtNumLb = new Label("500",TextFormatLib.format_0xffed89_12px);
         this.fastGoldPtNumLb.x = _loc10_.x;
         this.fastGoldPtNumLb.y = _loc10_.y + 2;
         addChild(this.fastGoldPtNumLb);
         this.fastGoldBtn = new Button(Globalization.getString("unionShop.15"),null,80,UIManager.getMultiUISkin("button_big"));
         this.fastGoldBtn.x = _loc9_.x + 10;
         this.fastGoldBtn.y = _loc4_.y + 23;
         addChild(this.fastGoldBtn);
         var _loc11_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc11_.width = 75;
         _loc11_.height = 20;
         _loc11_.x = 38;
         _loc11_.y = 165;
         addChild(_loc11_);
         var _loc12_:UISkin = UIManager.getUISkin("belly");
         _loc12_.x = _loc11_.x + 2;
         _loc12_.y = _loc11_.y + 1;
         addChild(_loc12_);
         this.bellyCostLb = new Label("100000",TextFormatLib.format_0xffed89_12px);
         this.bellyCostLb.x = _loc12_.x + 20;
         this.bellyCostLb.y = _loc12_.y;
         this.bellyCostLb.width = 60;
         this.bellyCostLb.autoSize = "center";
         addChild(this.bellyCostLb);
         var _loc13_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc13_.width = 75;
         _loc13_.height = 20;
         _loc13_.x = 138;
         _loc13_.y = 165;
         addChild(_loc13_);
         _loc14_ = UIManager.getUISkin("gold");
         _loc14_.x = _loc13_.x + 2;
         _loc14_.y = _loc13_.y + 1;
         addChild(_loc14_);
         this.goldCostLb = new Label("50",TextFormatLib.format_0xffed89_12px);
         this.goldCostLb.width = 60;
         this.goldCostLb.autoSize = "center";
         this.goldCostLb.x = _loc14_.x + 20;
         this.goldCostLb.y = _loc14_.y;
         addChild(this.goldCostLb);
         var _loc15_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc15_.width = 75;
         _loc15_.height = 20;
         _loc15_.x = 238;
         _loc15_.y = 165;
         addChild(_loc15_);
         _loc14_ = UIManager.getUISkin("gold");
         _loc14_.x = _loc15_.x + 2;
         _loc14_.y = _loc15_.y + 1;
         addChild(_loc14_);
         this.goldCostMoreLb = new Label("500",TextFormatLib.format_0xffed89_12px);
         this.goldCostMoreLb.width = 60;
         this.goldCostMoreLb.autoSize = "center";
         this.goldCostMoreLb.x = _loc14_.x + 20;
         this.goldCostMoreLb.y = _loc14_.y;
         addChild(this.goldCostMoreLb);
         var _loc16_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc16_.width = 75;
         _loc16_.height = 20;
         _loc16_.x = 338 + 7;
         _loc16_.y = 165;
         addChild(_loc16_);
         var _loc17_:UISkin = UIManager.getUISkin("gold");
         _loc17_.x = _loc16_.x + 2;
         _loc17_.y = _loc16_.y + 1;
         addChild(_loc17_);
         this.fastGoldCostLb = new Label("500",TextFormatLib.format_0xffed89_12px);
         this.fastGoldCostLb.width = 60;
         this.fastGoldCostLb.autoSize = "center";
         this.fastGoldCostLb.x = _loc17_.x + 20;
         this.fastGoldCostLb.y = _loc17_.y;
         addChild(this.fastGoldCostLb);
         this.expLb = new Label(Globalization.getString("unionTechSkill.7"),TextFormatLib.format_0xffed89_12px);
         this.expLb.x = 165;
         this.expLb.y = 208;
         addChild(this.expLb);
         this.leftBuyLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.leftBuyLb.x = this.expLb.x;
         this.leftBuyLb.y = 228;
         addChild(this.leftBuyLb);
         this.leftBuyLb.htmlText = StringUtil.substitute(Globalization.getString("unionTechSkill.6"),param1);
         this.refreshBtn(param1);
         this.initXml();
         this.bellyBtn.addEventListener(MouseEvent.CLICK,this.bellyHandler);
         this.goldBtn.addEventListener(MouseEvent.CLICK,this.goldHandler);
         this.goldMoreBtn.addEventListener(MouseEvent.CLICK,this.goldMoreHandler);
         this.fastGoldBtn.addEventListener(MouseEvent.CLICK,this.fastGoldHandler);
      }
      
      private function initXml() : void
      {
         this.needBellyNum = 0;
         this.needGoldMoreNum = 0;
         this.needGoldNum = 0;
         var _loc1_:String = XmlManager.getXml("guildboss").children()[0].attribute("bellyCost");
         var _loc2_:String = XmlManager.getXml("guildboss").children()[0].attribute("juniorGoldCost");
         var _loc3_:String = XmlManager.getXml("guildboss").children()[0].attribute("seniorGoldCost");
         var _loc4_:String = XmlManager.getXml("guildboss").children()[0].attribute("batchGoldCost");
         var _loc5_:Array = [];
         _loc5_ = _loc1_.split("|");
         this.bellyPtNumLb.text = _loc5_[0];
         this.bellyCostLb.text = _loc5_[1];
         this.needBellyNum = int(_loc5_[1]);
         this.buyBellyNum = int(_loc5_[0]);
         _loc5_ = [];
         _loc5_ = _loc2_.split("|");
         this.goldPtNumLb.text = _loc5_[0];
         this.goldCostLb.text = _loc5_[1];
         this.needGoldNum = int(_loc5_[1]);
         this.buyGoldNum = int(_loc5_[0]);
         _loc5_ = [];
         _loc5_ = _loc3_.split("|");
         this.goldMorePtNumLb.text = _loc5_[0];
         this.goldCostMoreLb.text = _loc5_[1];
         this.needGoldMoreNum = int(_loc5_[1]);
         this.buyGoldMoreNum = int(_loc5_[0]);
         _loc5_ = [];
         _loc5_ = _loc4_.split("|");
         this.fastGoldPtNumLb.text = _loc5_[0];
         this.fastGoldCostLb.text = _loc5_[1];
         this.fastNeedGoldNum = int(_loc5_[1]);
         this.fastBuyGoldNum = int(_loc5_[0]);
      }
      
      private function bellyHandler(param1:MouseEvent) : void
      {
         if(this.leftNum <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("unionTechSkill.9"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().userData.belly_num < this.needBellyNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.5"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CLICK_BUY_UNIONPOINT,{
            "type":0,
            "cost":this.needBellyNum,
            "getNum":this.buyBellyNum
         });
      }
      
      private function goldHandler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().userData.gold_num < this.needGoldNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CLICK_BUY_UNIONPOINT,{
            "type":1,
            "cost":this.needGoldNum,
            "getNum":this.buyGoldNum
         });
      }
      
      private function goldMoreHandler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().userData.gold_num < this.needGoldMoreNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CLICK_BUY_UNIONPOINT,{
            "type":2,
            "cost":this.needGoldMoreNum,
            "getNum":this.buyGoldMoreNum
         });
      }
      
      private function fastGoldHandler(param1:MouseEvent) : void
      {
         if(MainData.getInstance().userData.gold_num < this.fastNeedGoldNum)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("servicechallengeworship.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CLICK_BUY_UNIONPOINT,{
            "type":3,
            "cost":this.fastNeedGoldNum,
            "getNum":this.fastBuyGoldNum
         });
      }
      
      public function refreshBtn(param1:int) : void
      {
         this.leftNum = param1;
         var _loc2_:int = param1;
         if(_loc2_ <= 0)
         {
            _loc2_ = 0;
         }
         this.leftBuyLb.htmlText = StringUtil.substitute(Globalization.getString("unionTechSkill.6"),_loc2_);
         if(_loc2_ <= 0)
         {
            this.bellyBtn.mouseEnabled = false;
            this.bellyBtn.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this.bellyBtn.mouseEnabled = true;
            this.bellyBtn.filters = [];
         }
      }
      
      override public function dispose() : void
      {
         this.bellyBtn.removeEventListener(MouseEvent.CLICK,this.bellyHandler);
         this.goldBtn.removeEventListener(MouseEvent.CLICK,this.goldHandler);
         this.goldMoreBtn.removeEventListener(MouseEvent.CLICK,this.goldMoreHandler);
         super.dispose();
      }
   }
}

