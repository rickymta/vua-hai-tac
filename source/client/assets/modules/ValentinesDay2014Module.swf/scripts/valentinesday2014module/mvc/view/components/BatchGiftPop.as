package valentinesday2014module.mvc.view.components
{
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import valentinesday2014module.mvc.model.DataProxy;
   import valentinesday2014module.mvc.model.ServiceProxy;
   import valentinesday2014module.mvc.view.utils.GL;
   
   public class BatchGiftPop extends PopUpWindow
   {
      
      public static const NAME:String = "valentinesday2014module.mvc.view.components.BatchGiftPop";
      
      private var btnArr:Array;
      
      private var _input:TextField;
      
      private var _goldTip:Label;
      
      private var _gold:int;
      
      private var numArr:Array;
      
      private var itemGold:int;
      
      private var _dataProxy:DataProxy;
      
      public function BatchGiftPop()
      {
         var str:String = null;
         var bg:UISkin = null;
         var optionBG:UISkin = null;
         var i:int = 0;
         var batch0:Label = null;
         var batch1:Label = null;
         var inputBG:UISkin = null;
         var format:TextFormat = null;
         var confirm:Button = null;
         var cancel:Button = null;
         var btn:Button = null;
         this.btnArr = [];
         this.numArr = [10,20,50,100];
         this._dataProxy = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
         super(306,212);
         title = Globalization.getString("ValentinesDay2014Module.8");
         str = XmlManager.chrismasWelfare.children().(@type == 5).attribute("item");
         this.itemGold = int(str.split("|")[2]);
         bg = addChild(UIManager.getUISkin("pane_bg_light")) as UISkin;
         bg.x = 6;
         bg.y = 30;
         bg.setSize(292,136);
         optionBG = addChild(UIManager.getUISkin("train_bg")) as UISkin;
         optionBG.x = 16;
         optionBG.y = 40;
         optionBG.setSize(272,64);
         i = 0;
         while(i < this.numArr.length)
         {
            btn = new Button(String(this.numArr[i]),null,52,UIManager.getMultiUISkin("BatchStrengthen" + i));
            btn.x = 30 + 62 * i;
            btn.y = 46;
            btn.name = this.numArr[i];
            btn.addEventListener(MouseEvent.CLICK,this.selectClick);
            this.addChild(btn);
            this.btnArr.push(btn);
            i++;
         }
         batch0 = addChild(new Label(Globalization.getString("ValentinesDay2014Module.8"),TextFormatLib.format_0xFFB932_14px)) as Label;
         batch1 = addChild(new Label(Globalization.getString("DigTreasure.13"),TextFormatLib.format_0xFFB932_14px)) as Label;
         batch0.x = 60;
         batch1.x = 212;
         batch0.y = batch1.y = 110;
         inputBG = addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
         inputBG.x = 128;
         inputBG.y = 110;
         inputBG.setSize(82,22);
         this._input = addChild(new TextField()) as TextField;
         this._input.x = 128;
         this._input.y = 111;
         this._input.width = 76;
         this._input.height = 18;
         this._input.type = TextFieldType.INPUT;
         this._input.restrict = "0-9";
         format = new TextFormat("Verdana",14,16777215);
         format.align = TextFormatAlign.CENTER;
         this._input.defaultTextFormat = format;
         this._input.border = true;
         this._input.maxChars = 3;
         this._input.text = String(this.numArr[0]);
         this._input.addEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         this._goldTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._goldTip.x = 14;
         this._goldTip.y = 136;
         this._goldTip.autoSize = TextFieldAutoSize.CENTER;
         this._goldTip.width = 277;
         confirm = addChild(new Button(Globalization.getString("Globalization.37"),null,80)) as Button;
         confirm.x = 60;
         cancel = addChild(new Button(Globalization.getString("Globalization.38"),null,80)) as Button;
         cancel.x = 168;
         confirm.y = cancel.y = 170;
         confirm.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
         cancel.addEventListener(MouseEvent.CLICK,this.onCancelClick);
         this.checkInput();
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.BAG_FULL,
               "textFormat":TextFormatLib.format_0xFF0000_20px_s
            });
            return;
         }
         if(this._gold > MainData.getInstance().userData.gold_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.25"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_s
            });
            return;
         }
         var _loc2_:ServiceProxy = AppFacade.instance.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         _loc2_.exchange(int(this._input.text),this._gold);
         this.close();
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      public function _numfocusOutHandler(param1:FocusEvent) : void
      {
         this.checkInput();
      }
      
      private function checkInput() : void
      {
         var _loc3_:DataProxy = null;
         var _loc1_:int = int(this._input.text);
         var _loc2_:int = int(this.numArr[this.numArr.length - 1]);
         if(_loc1_ < 1)
         {
            _loc1_ = 1;
         }
         else if(_loc1_ > _loc2_)
         {
            _loc1_ = _loc2_;
         }
         this._gold = 0;
         if(this._dataProxy.dataVO.expendGoodNumNow < _loc1_)
         {
            _loc3_ = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
            this._gold = (_loc1_ - this._dataProxy.dataVO.expendGoodNumNow) * this.itemGold;
            this._goldTip.htmlText = StringUtil.substitute(Globalization.getString("ValentinesDay2014Module.9"),_loc3_.dataVO.expendGoodName,this._gold,_loc1_);
         }
         else
         {
            this._goldTip.htmlText = "";
         }
         this._input.text = _loc1_.toString();
      }
      
      private function stopEvent(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function selectClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.btnArr.indexOf(param1.currentTarget);
         var _loc3_:int = 0;
         while(_loc3_ < this.btnArr.length)
         {
            if(_loc3_ == _loc2_)
            {
               this.btnArr[_loc3_].enabled = false;
               this.btnArr[_loc3_].filters = [];
               this.btnArr[_loc3_].goState(2);
               this._input.text = this.btnArr[_loc3_].name;
               this.checkInput();
            }
            else
            {
               this.btnArr[_loc3_].enabled = true;
               this.btnArr[_loc3_].goState(0);
            }
            _loc3_++;
         }
      }
      
      override public function show(param1:Object) : void
      {
         this.checkInput();
      }
      
      override public function close() : void
      {
         this._input.removeEventListener(FocusEvent.FOCUS_OUT,this._numfocusOutHandler);
         super.close();
      }
   }
}

