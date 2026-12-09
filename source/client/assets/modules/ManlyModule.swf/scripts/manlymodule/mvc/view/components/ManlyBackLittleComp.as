package manlymodule.mvc.view.components
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ManlyBackLittleComp extends UISprite
   {
      
      private var _numInput:TextInput;
      
      private var _reduceBtn:ImgButton;
      
      private var _addBtn:ImgButton;
      
      private var _allBackBtn:Button;
      
      private var _backMC:MovieClip;
      
      private var valueLb:Label;
      
      private var backLable:Label;
      
      public var lowLv:int;
      
      public var maxLv:int;
      
      public var singlePrice:int;
      
      public var manlyNum:int;
      
      public var itemOneId:int;
      
      public var curGrade:int;
      
      public var backManlyNum:int;
      
      private var line:UISkin;
      
      private var manlyName:String;
      
      private var manlyTypeId:int;
      
      private var backInfoArr:Array = [];
      
      private var dangLb:Label;
      
      public function ManlyBackLittleComp(param1:int, param2:TextFormat)
      {
         super();
         this.line = UIManager.getUISkin("text_bg_2");
         this.line.width = 300;
         this.line.y = -10;
         this.line.height = 80;
         addChild(this.line);
         this.manlyTypeId = param1;
         this._backMC = new MovieClip();
         this._backMC = AssetManager.getMc("manlymodule.Property" + param1);
         this._backMC.x = 0;
         this._backMC.y = -10;
         addChild(this._backMC);
         this.backLable = new Label("",param2);
         this.backLable.x = this._backMC.x + 70;
         this.backLable.y = 3;
         addChild(this.backLable);
         this.dangLb = new Label(Globalization.getString("manlyBackWin.4"),param2);
         this._reduceBtn = addChild(new ImgButton(UIManager.getMultiUISkin("minus"))) as ImgButton;
         this._reduceBtn.x = this.backLable.x + 150;
         this._reduceBtn.y = 0;
         this._numInput = addChild(new TextInput("",30)) as TextInput;
         this._numInput.x = this.backLable.x + 85;
         this._numInput.y = this._reduceBtn.y + 2;
         this._numInput.restrict = "0-9";
         this._numInput.addEventListener(Event.CHANGE,this.onChangeText);
         this.dangLb.x = this._numInput.x + 35;
         this.dangLb.y = this.backLable.y;
         addChild(this.dangLb);
         this._addBtn = addChild(new ImgButton(UIManager.getMultiUISkin("plus"))) as ImgButton;
         this._addBtn.x = this._reduceBtn.x + 35;
         this._addBtn.y = this._reduceBtn.y;
         this._allBackBtn = addChild(new Button(Globalization.getString("manlyBackWin.6"),TextFormatLib.format_0xffed89_12px,60,UIManager.getMultiUISkin("btn_topMenu"))) as Button;
         this._allBackBtn.setTextOffset(0,-2);
         this._allBackBtn.x = this._reduceBtn.x - 150;
         this._allBackBtn.y = this._reduceBtn.y + 25 + 10;
         this.valueLb = new Label("",param2);
         this.valueLb.x = this.backLable.x + 85;
         this.valueLb.y = this.backLable.y + 25 + 10;
         addChild(this.valueLb);
         this._reduceBtn.addEventListener(MouseEvent.CLICK,this.reduceHandler);
         this._addBtn.addEventListener(MouseEvent.CLICK,this.addHandler);
         this._allBackBtn.addEventListener(MouseEvent.CLICK,this.allBackHandler);
      }
      
      public function setItemInfo(param1:int, param2:int, param3:int, param4:int, param5:Array) : void
      {
         this.lowLv = param2;
         this.maxLv = param3;
         this.manlyNum = param4;
         if(param1 == 0)
         {
            this.backLable.text = Globalization.getString("manlyBackWin.7");
            this.manlyName = Globalization.getString("manlyBackWin.10");
         }
         else if(param1 == 1)
         {
            this.backLable.text = Globalization.getString("manlyBackWin.8");
            this.manlyName = Globalization.getString("manlyBackWin.11");
         }
         else if(param1 == 2)
         {
            this.backLable.text = Globalization.getString("manlyBackWin.9");
            this.manlyName = Globalization.getString("manlyBackWin.12");
         }
         this.backInfoArr = param5;
         this.updateCost(this.maxLv);
      }
      
      private function allBackHandler(param1:MouseEvent) : void
      {
         this.updateCost(int(this.lowLv));
      }
      
      private function reduceHandler(param1:MouseEvent) : void
      {
         this.updateCost(int(this._numInput.text) - 1);
      }
      
      private function addHandler(param1:MouseEvent) : void
      {
         this.updateCost(int(this._numInput.text) + 1);
      }
      
      private function onChangeText(param1:Event) : void
      {
         this.updateCost(int(this._numInput.text));
      }
      
      private function updateCost(param1:int = 1) : void
      {
         var curLv:int = 0;
         var needPro:int = 0;
         var numPercent:int = 0;
         var exchangeNum:int = param1;
         if(exchangeNum <= this.lowLv)
         {
            this._numInput.text = String(this.lowLv);
            this._addBtn.enabled = false;
            this._reduceBtn.enabled = false;
            this.curGrade = this.lowLv;
            if(this.maxLv > exchangeNum)
            {
               this._addBtn.enabled = true;
            }
         }
         else if(exchangeNum >= this.maxLv)
         {
            this.curGrade = this.maxLv;
            this._numInput.text = String(this.maxLv);
            this._addBtn.enabled = false;
            this._reduceBtn.enabled = true;
         }
         else
         {
            this.curGrade = exchangeNum;
            this._numInput.text = String(exchangeNum);
            this._reduceBtn.enabled = true;
            this._addBtn.enabled = true;
         }
         if(this.curGrade == 0)
         {
            this.backManlyNum = this.manlyNum;
         }
         else if(this.curGrade == this.maxLv)
         {
            this.backManlyNum = 0;
         }
         else
         {
            curLv = this.curGrade - 1;
            needPro = int(XmlManager.manlyPropertyXML.children().(@id == curLv).attribute("upgradeNeed"));
            if(this.backInfoArr.length != 0)
            {
               numPercent = int(this.backInfoArr[this.manlyTypeId][1]);
            }
            this.backManlyNum = Math.floor((this.manlyNum - needPro) / numPercent) * numPercent;
         }
         this.valueLb.text = this.manlyName + ":" + this.backManlyNum;
         AppFacade.instance.sendNotification(NoticeConst.MANLY_BACK_REFRESH_GOLDANDITEM,{
            "tid":this.manlyTypeId,
            "backNum":this.backManlyNum
         });
      }
   }
}

