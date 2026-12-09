package fire.view.mc
{
   import fire.manager.*;
   import fire.view.FireworksDropWin;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.valuableBook.ValuableBookManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   
   public class FireworksUI extends Sprite
   {
      
      private static const MAX_NUM:int = 3;
      
      public var fireExchangeBtn:Button;
      
      public var fireNumLabel:Label;
      
      public var exchangeNumLabel:Label;
      
      public var selFireItem:FireworksItem;
      
      public function FireworksUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var bg:UISkin = null;
         var xml:XML = null;
         var startTime:String = null;
         var endTime:String = null;
         var timeLabel:Label = null;
         var descSp:Sprite = null;
         var descScroll:ScrollPane = null;
         var ruleTitle:Label = null;
         var ruleDesc:Label = null;
         var descText:String = null;
         var dropBtn:ImgButton = null;
         var bg2:UISkin = null;
         var exchangeArr:Array = null;
         var i:int = 0;
         var myFireLabel:Label = null;
         var myNumLabel:Label = null;
         var fireItem:FireworksItem = null;
         bg = UIManager.getUISkin("fireworksBottomBg2");
         this.addChild(bg);
         xml = XmlManager.getXml("chrismasWelfare").children().(@type == FireworkManager.ACTIVITY_TYPE)[0];
         startTime = StringToDate.parseTimeString(xml.@opentime,true);
         endTime = StringToDate.parseTimeString(xml.@endtime,true);
         timeLabel = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         timeLabel.width = 570;
         timeLabel.wordWrap = true;
         timeLabel.x = 12;
         timeLabel.y = 12;
         this.addChild(timeLabel);
         timeLabel.htmlText = StringUtil.substitute(Globalization.getString("horseFireworks.2"),startTime,endTime);
         descSp = new Sprite();
         descScroll = new ScrollPane(580,92);
         descScroll.x = 12;
         descScroll.y = 32;
         descScroll.addToPane(descSp);
         this.addChild(descScroll);
         ruleTitle = new Label(Globalization.getString("cardActivityAct.17"),TextFormatLib.format_0x00FF00_12px);
         descSp.addChild(ruleTitle);
         ruleDesc = new Label("",TextFormatLib.format_0xffea00_12px);
         ruleDesc.x = 60;
         ruleDesc.width = 500;
         ruleDesc.wordWrap = true;
         descSp.addChild(ruleDesc);
         descText = String(xml.@description).replace(/\\n/g,"\n");
         descText = ValuableBookManager.transferStr(descText);
         ruleDesc.htmlText = descText;
         dropBtn = new ImgButton(UIManager.getMultiUISkin("rewardDropBtn"));
         dropBtn.x = 500;
         dropBtn.y = 8;
         this.addChild(dropBtn);
         dropBtn.addEventListener(MouseEvent.CLICK,this.onDropClick);
         bg2 = UIManager.getUISkin("fireworksBottomBg");
         bg2.x = -6;
         bg2.y = 132;
         this.addChild(bg2);
         exchangeArr = FireworkManager.getFireworkInfo();
         i = 0;
         while(i < MAX_NUM)
         {
            fireItem = new FireworksItem(i + 1);
            fireItem.x = 36 + i * 184;
            fireItem.y = 140;
            this.addChild(fireItem);
            fireItem.setExchangeData(exchangeArr[i]);
            fireItem.addEventListener(MouseEvent.CLICK,this.setSelItem);
            i++;
         }
         this.fireExchangeBtn = new Button(Globalization.getString("equipmentExchange.5"),null,60,UIManager.getMultiUISkin("button_big"));
         this.fireExchangeBtn.x = 272;
         this.fireExchangeBtn.y = 358;
         this.addChild(this.fireExchangeBtn);
         myFireLabel = new Label(Globalization.getString("horseFireworks.7"),TextFormatLib.format_0xFFED89_12px);
         myFireLabel.x = 426;
         myFireLabel.y = 355;
         this.addChild(myFireLabel);
         this.fireNumLabel = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.fireNumLabel.x = 520;
         this.fireNumLabel.y = 355;
         this.addChild(this.fireNumLabel);
         myNumLabel = new Label(Globalization.getString("horseFireworks.15"),TextFormatLib.format_0xFFED89_12px);
         myNumLabel.x = 426;
         myNumLabel.y = 372;
         this.addChild(myNumLabel);
         this.exchangeNumLabel = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.exchangeNumLabel.x = 520;
         this.exchangeNumLabel.y = 372;
         this.addChild(this.exchangeNumLabel);
         // VN labels are longer than the original: put the numbers right after the longest label
         var labelW:Number = Math.max(myFireLabel.width,myNumLabel.width);
         var labelX:Number = Math.min(426,590 - labelW - 40);
         myFireLabel.x = labelX;
         myNumLabel.x = labelX;
         this.fireNumLabel.x = labelX + labelW + 4;
         this.exchangeNumLabel.x = labelX + labelW + 4;
      }
      
      private function onDropClick(param1:MouseEvent) : void
      {
         var _loc2_:FireworksDropWin = null;
         if(PopUpCenter.containsWin(FireworksDropWin.NAME))
         {
            PopUpCenter.removePopUp(FireworksDropWin.NAME);
         }
         else
         {
            _loc2_ = new FireworksDropWin();
            PopUpCenter.addPopUp(FireworksDropWin.NAME,_loc2_,true,true);
         }
      }
      
      private function setSelItem(param1:MouseEvent) : void
      {
         var _loc2_:FireworksItem = param1.target as FireworksItem;
         if(this.selFireItem)
         {
            this.selFireItem.selBg = false;
         }
         this.selFireItem = _loc2_;
         this.selFireItem.selBg = true;
      }
      
      public function get exchangeId() : int
      {
         return this.selFireItem ? this.selFireItem.id : 0;
      }
      
      public function get exchangeTempId() : int
      {
         return this.selFireItem ? this.selFireItem.tempId : 0;
      }
   }
}

