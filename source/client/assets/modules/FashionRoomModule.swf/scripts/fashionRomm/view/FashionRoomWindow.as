package fashionRomm.view
{
   import fashionRomm.mediator.FashionRoomMediator;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class FashionRoomWindow extends PopUpWindow
   {
      
      private var ruleBg:UISkin;
      
      public var fashionGroup:FashionShowGroup;
      
      private var _ruleLbl:Label;
      
      private var contentBg:UISkin;
      
      private var _showFashionTxt:Label;
      
      public var curPropertyLbl:Label;
      
      public var curNum:Label;
      
      public var numTxt:Label;
      
      public var nextNumTxt:Label;
      
      public var nextNum:Label;
      
      public var nextPropertyLbl:Label;
      
      private var proTxt:Label;
      
      private var nextProTxt:Label;
      
      private var proBg:UISkin;
      
      private var curBg:UISkin;
      
      private var nextBg:UISkin;
      
      private var jianLabl:Label;
      
      private var nextJianLbl:Label;
      
      private var helpBtn:Button;
      
      private var helpWindow:FashionHelpWindow;
      
      private var tab:TabPane;
      
      private var addY:int = 0;
      
      public function FashionRoomWindow()
      {
         super(790,440);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("roomTitle").bitmapData,-25);
         this.init();
         AppFacade.instance.registerMediator(new FashionRoomMediator(this));
      }
      
      private function init() : void
      {
         this.ruleBg = UIManager.getUISkin("fashionRoom_titleBg");
         this.ruleBg.x = 13;
         this.ruleBg.y = 30 + this.addY;
         addChild(this.ruleBg);
         this.contentBg = UIManager.getUISkin("group_bg");
         this.contentBg.width = 585;
         this.contentBg.height = 275;
         addChild(this.contentBg);
         this.contentBg.x = 9;
         this.contentBg.y = 140 + this.addY;
         this.proBg = UIManager.getUISkin("group_bg");
         this.proBg.width = 185;
         this.proBg.height = 275;
         addChild(this.proBg);
         this.proBg.x = this.contentBg.width + this.contentBg.x + 2;
         this.proBg.y = 140 + this.addY;
         this.helpBtn = new Button("",null,120,UIManager.getMultiUISkin("soul_Help_button"));
         addChild(this.helpBtn);
         this.helpBtn.x = 700;
         this.helpBtn.y = 50 + this.addY;
         this.curBg = UIManager.getUISkin("curBg");
         this.curBg.width = 171;
         this.curBg.height = 125;
         addChild(this.curBg);
         this.curBg.x = this.proBg.x + 7;
         this.curBg.y = this.proBg.y + 7;
         this.nextBg = UIManager.getUISkin("nextBg");
         this.nextBg.width = 171;
         this.nextBg.height = 125;
         addChild(this.nextBg);
         this.nextBg.x = this.proBg.x + 7;
         this.nextBg.y = this.curBg.y + this.curBg.height + 7;
         this._ruleLbl = new Label("",TextFormatLib.format_0xffed89_14px);
         var _loc1_:String = Globalization.getString("fashionRoom.1");
         this._ruleLbl.htmlText = decodeURIComponent(_loc1_.replace(/\\n/g,"\n"));
         this._ruleLbl.height = 105;
         addChild(this._ruleLbl);
         this._ruleLbl.x = 30;
         this._ruleLbl.y = 40 + this.addY;
         this.curNum = new Label(Globalization.getString("fashionRoom.3"),TextFormatLib.format_0xffed89_12px);
         addChild(this.curNum);
         this.curNum.x = 615;
         this.curNum.y = 150 + this.addY;
         this.numTxt = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.numTxt);
         this.numTxt.x = this.curNum.x + this.curNum.width + 10;
         this.numTxt.y = this.curNum.y;
         this.jianLabl = new Label(Globalization.getString("fashionRoom.7"),TextFormatLib.format_0xffed89_12px);
         addChild(this.jianLabl);
         this.jianLabl.x = this.numTxt.x + this.numTxt.width + 10;
         this.jianLabl.y = this.numTxt.y;
         this.proTxt = new Label(Globalization.getString("fashionRoom.4"),TextFormatLib.format_0xffed89_12px);
         addChild(this.proTxt);
         this.proTxt.x = 615;
         this.proTxt.y = this.curNum.height + this.curNum.y;
         var _loc2_:TextFormat = new TextFormat("Verdana",12,65280);
         _loc2_.leading = 4;
         this.curPropertyLbl = new Label("",_loc2_);
         this.curPropertyLbl.width = 180;
         this.curPropertyLbl.wordWrap = true;
         this.curPropertyLbl.multiline = true;
         this.curPropertyLbl.x = 605;
         this.curPropertyLbl.y = this.proTxt.y + 18;
         addChild(this.curPropertyLbl);
         this.nextNum = new Label(Globalization.getString("fashionRoom.5"),TextFormatLib.format_0xffed89_12px);
         addChild(this.nextNum);
         this.nextNum.x = 615;
         this.nextNum.y = 285 + this.addY;
         this.nextNumTxt = new Label("0",TextFormatLib.format_0x00FF00_12px);
         addChild(this.nextNumTxt);
         this.nextNumTxt.x = this.nextNum.x + this.nextNum.width + 10;
         this.nextNumTxt.y = this.nextNum.y;
         this.nextJianLbl = new Label(Globalization.getString("fashionRoom.7"),TextFormatLib.format_0xffed89_12px);
         addChild(this.nextJianLbl);
         this.nextJianLbl.x = this.nextNumTxt.x + this.nextNumTxt.width + 5;
         this.nextJianLbl.y = this.nextNumTxt.y;
         this.nextProTxt = new Label(Globalization.getString("fashionRoom.6"),TextFormatLib.format_0xffed89_12px);
         addChild(this.nextProTxt);
         this.nextProTxt.x = 615;
         this.nextProTxt.y = this.nextNum.y + this.nextNum.height;
         this.nextPropertyLbl = new Label("",_loc2_);
         this.nextPropertyLbl.width = 180;
         this.nextPropertyLbl.wordWrap = true;
         this.nextPropertyLbl.multiline = true;
         this.nextPropertyLbl.x = 605;
         this.nextPropertyLbl.y = this.nextProTxt.y + 18;
         addChild(this.nextPropertyLbl);
         this.fashionGroup = new FashionShowGroup();
         addChild(this.fashionGroup);
         this.fashionGroup.x = 20;
         this.fashionGroup.y = 230 + this.addY;
         this.helpBtn.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 0)
         {
         }
         if(this.tab.selectedIndex == 1)
         {
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         if(Boolean(this.helpWindow) && this.helpWindow.parent == null)
         {
            this.helpWindow = null;
         }
         if(this.helpWindow != null)
         {
            this.helpWindow.parent.removeChild(this.helpWindow);
            this.helpWindow = null;
         }
         else
         {
            this.helpWindow = new FashionHelpWindow();
            PopUpCenter.addPopUp(FashionHelpWindow.NAME,this.helpWindow,true,true);
            this.helpWindow.confirmBtn.addEventListener(MouseEvent.CLICK,this.clickHandler);
         }
      }
      
      public function updataTxt(param1:int, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc3_:int = param1 + 1;
         this.curPropertyLbl.htmlText = "";
         this.nextPropertyLbl.htmlText = "";
         if(param1 == 0)
         {
            this.curPropertyLbl.text = "";
            _loc4_ = this.getProValueStr(_loc3_,param2);
            this.nextPropertyLbl.htmlText = decodeURIComponent(_loc4_.replace(/\\n/g,"\n"));
            this.numTxt.htmlText = param1 + "";
            this.nextNumTxt.htmlText = _loc3_ + "";
         }
         else
         {
            _loc5_ = this.getProValueStr(param1,param2);
            this.curPropertyLbl.htmlText = decodeURIComponent(_loc5_.replace(/\\n/g,"\n"));
            this.numTxt.htmlText = param1 + "";
            _loc6_ = this.getProValueStr(_loc3_,param2);
            this.nextPropertyLbl.htmlText = decodeURIComponent(_loc6_.replace(/\\n/g,"\n"));
            this.nextNumTxt.htmlText = _loc3_ + "";
         }
      }
      
      private function getProValueStr(param1:int, param2:int) : String
      {
         var propertyStr:String = null;
         var propertyArr:Array = null;
         var lastProArr:Array = null;
         var proValueStr:String = null;
         var m:int = 0;
         var i:int = 0;
         var n:int = 0;
         var proId:String = null;
         var addProValue:String = null;
         var valuePro:int = 0;
         var curValueStr:String = null;
         var repSpaceStr:String = null;
         var strr:String = null;
         var num:int = param1;
         var htid:int = param2;
         propertyStr = XmlManager.fashionPrizeXML.children().(@htid == htid).attribute("property" + num);
         propertyArr = propertyStr.split(",");
         lastProArr = [];
         proValueStr = "";
         m = 1;
         i = 0;
         while(i < propertyArr.length)
         {
            lastProArr.push(propertyArr[i].split("|"));
            i++;
         }
         n = 0;
         while(n < lastProArr.length)
         {
            proId = lastProArr[n][0];
            addProValue = lastProArr[n][1];
            valuePro = int(lastProArr[n][1]);
            curValueStr = XmlManager.affixConf.children().(@id == proId).attribute("print");
            repSpaceStr = curValueStr.replace(/([ 　]{1})/g,"");
            strr = repSpaceStr.replace("{s}",addProValue);
            if(m % 2 == 0)
            {
               proValueStr += strr + "\n";
            }
            else if(valuePro < 100)
            {
               proValueStr += strr + "   ";
            }
            else if(valuePro >= 100)
            {
               proValueStr += strr + " ";
            }
            m++;
            n++;
         }
         return proValueStr;
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(FashionRoomMediator.NAME);
      }
   }
}

