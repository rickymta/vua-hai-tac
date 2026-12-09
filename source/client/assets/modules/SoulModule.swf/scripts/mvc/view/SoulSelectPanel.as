package mvc.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.BaseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SoulSelectPanel extends PopUpWindow
   {
      
      public static const NAME:String = "SoulSelectPanel";
      
      public static const STARTSOUL:String = "STARTSOUL";
      
      public var bellyBtn:RadioButton;
      
      public var goldSmallBtn:RadioButton;
      
      public var goldBigBtn:RadioButton;
      
      public var num1:RadioButton;
      
      public var num2:RadioButton;
      
      public var num3:RadioButton;
      
      public var startSoulBtn:Button;
      
      private var bg1:UISkin;
      
      private var txt:Label;
      
      private var count:int;
      
      private var growId:int;
      
      private var numId:int;
      
      public function SoulSelectPanel()
      {
         super(412,285);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("soul_Title").bitmapData);
         this.bg1 = UIManager.getUISkin("group_bg");
         this.bg1.setSize(391,96);
         this.bg1.x = 12;
         this.bg1.y = 38;
         this.addChild(this.bg1);
         this.txt = new Label(Globalization.getString("SoulW.90"),TextFormatLib.format_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.txt.x = 17;
         this.txt.y = 46;
         this.txt.width = 385;
         this.txt.autoSize = "center";
         this.addChild(this.txt);
         var _loc1_:UISkin = UIManager.getUISkin("line2");
         _loc1_.x = 15;
         _loc1_.y = 72;
         _loc1_.width = 380;
         this.addChild(_loc1_);
         this.bellyBtn = new RadioButton(Globalization.getString("SoulW.91"),TextFormatLib.format_0xFFB932_12px,null,false);
         this.bellyBtn.x = 54;
         this.bellyBtn.y = 86;
         this.bellyBtn.isCheck = true;
         this.addChild(this.bellyBtn);
         this.goldSmallBtn = new RadioButton(Globalization.getString("SoulW.92"),TextFormatLib.format_0xFFB932_12px,null,false);
         this.goldSmallBtn.x = 165;
         this.goldSmallBtn.y = 86;
         this.addChild(this.goldSmallBtn);
         this.goldBigBtn = new RadioButton(Globalization.getString("SoulW.93"),TextFormatLib.format_0xFFB932_12px,null,false);
         this.goldBigBtn.x = 276;
         this.goldBigBtn.y = 86;
         this.addChild(this.goldBigBtn);
         this.goldBigBtn.addEventListener(ButtonEvent.Button_turnOn,this.onGoldBtn);
         this.goldBigBtn.addEventListener(ButtonEvent.Button_turnOff,this.offGoldBtn);
         this.goldBigBtn.gpName = this.goldSmallBtn.gpName = this.bellyBtn.gpName = "radiobutton";
         this.bg1 = UIManager.getUISkin("group_bg");
         this.bg1.setSize(391,96);
         this.bg1.x = 12;
         this.bg1.y = 140;
         this.addChild(this.bg1);
         this.txt = new Label(Globalization.getString("SoulW.94"),TextFormatLib.format_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.txt.y = 148;
         this.txt.width = 385;
         this.txt.autoSize = "center";
         this.addChild(this.txt);
         var _loc2_:UISkin = UIManager.getUISkin("line2");
         _loc2_.x = 15;
         _loc2_.y = 172;
         _loc2_.width = 380;
         this.addChild(_loc2_);
         this.num1 = new RadioButton(Globalization.getString("SoulW.95"),TextFormatLib.format_0xFFB932_12px,null,false);
         this.num1.x = 54;
         this.num1.y = 186;
         this.num1.isCheck = true;
         this.addChild(this.num1);
         this.num2 = new RadioButton(Globalization.getString("SoulW.96"),TextFormatLib.format_0xFFB932_12px,null,false);
         this.num2.x = 165;
         this.num2.y = 186;
         this.addChild(this.num2);
         this.num3 = new RadioButton(Globalization.getString("SoulW.97"),TextFormatLib.format_0xFFB932_12px,null,false);
         this.num3.x = 276;
         this.num3.y = 186;
         this.addChild(this.num3);
         this.num1.gpName = this.num2.gpName = this.num3.gpName = "radiobutton1";
         this.startSoulBtn = new Button(Globalization.getString("SoulW.98"),TextFormatLib.format_0xFFED89_12px,80,UIManager.getMultiUISkin("btn_normal"));
         this.startSoulBtn.x = this.width - this.startSoulBtn.width >> 1;
         this.startSoulBtn.y = 242;
         this.addChild(this.startSoulBtn);
         this.startSoulBtn.addEventListener(MouseEvent.CLICK,this.onStartSoulHandler);
      }
      
      private function offGoldBtn(param1:Event) : void
      {
         this.num1.mouseEnabled = true;
         this.num2.mouseEnabled = true;
         this.num3.mouseEnabled = true;
         this.num1.filters = [];
         this.num2.filters = [];
         this.num3.filters = [];
      }
      
      private function onGoldBtn(param1:Event) : void
      {
         this.num1.isCheck = true;
         this.num2.isCheck = false;
         this.num3.isCheck = false;
         this.num1.mouseEnabled = false;
         this.num2.mouseEnabled = false;
         this.num3.mouseEnabled = false;
         this.num1.filters = [FilterLib.enbaleFilter];
         this.num2.filters = [FilterLib.enbaleFilter];
         this.num3.filters = [FilterLib.enbaleFilter];
      }
      
      private function onStartSoulHandler(param1:MouseEvent) : void
      {
         var i:int;
         var j:int;
         var realNum:int = 0;
         var costBelly:int = 0;
         var juhunNum:int = 0;
         var juhunBellyNum:int = 0;
         var costGold:int = 0;
         var goldNum:int = 0;
         var event:MouseEvent = param1;
         var growArr:Array = [];
         var numArr:Array = [];
         var realArr:Array = [];
         growArr.push(this.bellyBtn.isCheck,this.goldSmallBtn.isCheck,this.goldBigBtn.isCheck);
         numArr.push(this.num1.isCheck,this.num2.isCheck,this.num3.isCheck);
         i = 0;
         while(i < growArr.length)
         {
            if(growArr[i])
            {
               this.growId = i + 1;
               break;
            }
            i++;
         }
         j = 0;
         while(j < numArr.length)
         {
            if(numArr[j])
            {
               this.numId = j + 1;
               break;
            }
            j++;
         }
         if(this.growId == 1)
         {
            costBelly = XmlManager.juhunXML.juhun.(@id == growId).@belly * this.numId + 100000;
            juhunNum = Math.floor(MainData.getInstance().userData.belly_num / costBelly);
            if(juhunNum >= this.count)
            {
               realNum = this.count;
            }
            else
            {
               realNum = juhunNum;
            }
            if(realNum == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("SoulM.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("SoulW.107"),realNum,costBelly * realNum),this.okFun,null,0,true);
         }
         else
         {
            juhunBellyNum = Math.floor(MainData.getInstance().userData.belly_num / 100000);
            costGold = XmlManager.juhunXML.juhun.(@id == growId).@gold * this.numId;
            goldNum = Math.floor(MainData.getInstance().userData.gold_num / costGold);
            realArr.push(goldNum,juhunBellyNum,this.count);
            realArr.sort(Array.NUMERIC);
            if(realArr[0] == 0)
            {
               if(MainData.getInstance().userData.belly_num >= 100000)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("SoulW.108"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("SoulM.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("SoulW.109"),realArr[0],100000 * realArr[0],costGold * realArr[0]),this.okFun,null,0,true);
         }
      }
      
      public function okFun() : void
      {
         dispatchEvent(new BaseEvent(SoulSelectPanel.STARTSOUL,[this.growId,this.numId]));
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         this.count = int(param1);
      }
      
      override public function close() : void
      {
         super.close();
      }
   }
}

