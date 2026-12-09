package game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.items.framework.items.DevilFruit;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DelFruitPanel extends PopUpWindow
   {
      
      public static const NAME:String = "DelFruitPanel";
      
      public var itemBtn:RadioButton;
      
      public var goldBtn:RadioButton;
      
      public var itemTxt:Label;
      
      public var goldTxt:Label;
      
      public var okFun:Button;
      
      public var celFun:Button;
      
      public var explain:Label;
      
      private var _data:Object;
      
      private var _needGold:int;
      
      private var _needItemID:int;
      
      private var _needItemNum:int;
      
      private var _maxNum:int;
      
      private var _needItemName:String;
      
      private var _type:int = 0;
      
      private var bellyBtn:RadioButton;
      
      private var bellyTxt:Label;
      
      private var _needBelly:int;
      
      public function DelFruitPanel(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         super(357,175);
         title = Globalization.getString("fruitInfo.17");
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(270,22);
         _loc5_.x = 25;
         _loc5_.y = 50;
         addChild(_loc5_);
         this.itemBtn = new RadioButton(Globalization.getString("fruitInfo.12"),TextFormatLib.format_0xFFB932_12px);
         this.itemBtn.x = 50;
         this.itemBtn.y = 52;
         addChild(this.itemBtn);
         this.itemTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.itemTxt.x = 150;
         this.itemTxt.y = 52;
         addChild(this.itemTxt);
         _loc5_ = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(270,22);
         _loc5_.x = 25;
         _loc5_.y = 80;
         addChild(_loc5_);
         this.goldBtn = new RadioButton(Globalization.getString("fruitInfo.11"),TextFormatLib.format_0xFFB932_12px);
         this.goldBtn.x = 50;
         this.goldBtn.y = 81;
         addChild(this.goldBtn);
         this.goldTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.goldTxt.x = 150;
         this.goldTxt.y = 81;
         addChild(this.goldTxt);
         _loc5_ = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(270,22);
         _loc5_.x = 25;
         _loc5_.y = 110;
         addChild(_loc5_);
         this.bellyBtn = new RadioButton(Globalization.getString("fruitInfo.10"),TextFormatLib.format_0xFFB932_12px);
         this.bellyBtn.x = 50;
         this.bellyBtn.y = 111;
         addChild(this.bellyBtn);
         this.bellyTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.bellyTxt.x = 150;
         this.bellyTxt.y = 111;
         addChild(this.bellyTxt);
         this.bellyBtn.gpName = this.itemBtn.gpName = this.goldBtn.gpName = "radiobutton";
         this.explain = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.explain.x = 50;
         this.explain.y = 115;
         addChild(this.explain);
         this.okFun = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_normal"));
         this.okFun.x = 54;
         this.okFun.y = 100;
         pane.addChild(this.okFun);
         this.celFun = new Button(Globalization.quxiao,TextFormatLib.format_0xFFB932_12px,68,UIManager.getMultiUISkin("btn_normal"));
         this.celFun.x = 210;
         this.celFun.y = 100;
         pane.addChild(this.celFun);
         this.celFun.addEventListener(MouseEvent.CLICK,this.closeHandler);
         this.okFun.addEventListener(MouseEvent.CLICK,this.okHandler);
         this.itemBtn.addEventListener(MouseEvent.CLICK,this.selectItemHandler);
         this.goldBtn.addEventListener(MouseEvent.CLICK,this.selectGoldHandler);
         this.bellyBtn.addEventListener(MouseEvent.CLICK,this.selectBellyHandler);
      }
      
      private function selectBellyHandler(param1:MouseEvent) : void
      {
         this._type = 2;
      }
      
      private function selectGoldHandler(param1:MouseEvent) : void
      {
         this._type = 3;
      }
      
      private function selectItemHandler(param1:MouseEvent) : void
      {
         this._type = 1;
      }
      
      private function okHandler(param1:MouseEvent) : void
      {
         if(this._type == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("fruitInfo.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         close();
         AppFacade.instance.sendNotification(NoticeConst.HERO_REMOVE_DEVILFRUIT,[this._data[1],this._data[2],this._type]);
      }
      
      private function closeHandler(param1:MouseEvent) : void
      {
         close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:String = null;
         this._data = param1;
         this._needGold = DevilFruit(param1[0]).getRemoveNeedGold();
         this._needBelly = DevilFruit(param1[0]).getRemoveNeedBelly();
         this._needItemID = DevilFruit(param1[0]).getRemoveNeedItem();
         this._needItemNum = DevilFruit(param1[0]).getRemoveNeedItemNum();
         var _loc2_:Boolean = false;
         if(this._needItemID == 0)
         {
            this.itemBtn.enabled = false;
            this.itemTxt.filters = [FilterLib.enbaleFilter];
         }
         else
         {
            this._maxNum = MainData.getInstance().bagData.userBag.numItems(this._needItemID);
            this._needItemName = MessageReceive.getItemColorName(this._needItemID);
            _loc3_ = this._maxNum >= this._needItemNum ? "#00ff00" : "#ff0000";
            this.itemTxt.htmlText = StringUtil.substitute(Globalization.getString("fruitInfo.15"),this._needItemName,_loc3_,this._maxNum,this._needItemNum);
            if(this._maxNum >= this._needItemNum)
            {
               this.itemBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
            }
            else
            {
               _loc2_ = true;
            }
         }
         this.goldTxt.text = StringUtil.substitute(Globalization.getString("fruitInfo.14"),this._needGold);
         this.bellyTxt.text = StringUtil.substitute(Globalization.getString("fruitInfo.13"),this._needBelly);
         if(this._needGold == 0)
         {
            this.goldBtn.enabled = false;
            this.goldTxt.filters = [FilterLib.enbaleFilter];
            this.goldTxt.text = "";
         }
         else if(_loc2_)
         {
            this.goldBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         else
         {
            this.itemBtn.enabled || this.goldBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         if(this._needBelly == 0)
         {
            this.bellyBtn.enabled = false;
            this.bellyTxt.filters = [FilterLib.enbaleFilter];
            this.bellyTxt.text = "";
         }
         else if(_loc2_)
         {
            this.bellyBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
         else
         {
            this.itemBtn.enabled || this.goldBtn.enabled || this.bellyBtn.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
   }
}

