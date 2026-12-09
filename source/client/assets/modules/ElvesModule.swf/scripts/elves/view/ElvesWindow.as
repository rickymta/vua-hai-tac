package elves.view
{
   import elves.mediators.ElvesMediator;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.elves.manager.*;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ElvesWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ElvesWindow";
      
      private var exp:ProgressBar;
      
      private var _proTF:Label;
      
      private var itemList:Array;
      
      private var cost:int;
      
      private var discount:int;
      
      private var theX:int = 20;
      
      private var theY:int = 15;
      
      private var space:int = 82;
      
      private var levelTF:Label;
      
      private var numberSP:UISprite;
      
      private var prevpageBtn:Button;
      
      private var nextpageBtn:Button;
      
      private var picIcon:Icon;
      
      private var toolTipsSP:UISprite;
      
      private var picList:XMLList;
      
      private var idList:Array;
      
      public function ElvesWindow()
      {
         var bg:UISkin;
         var bg1:UISkin;
         var bg2:UISkin;
         var activateAllBtn:Button;
         var len:int;
         var i:int;
         var page:PageNavigator;
         var barBorder:UISkin;
         var currentrice:UISkin;
         var originalPrice:UISkin;
         var cha:UISkin;
         var btn:ImgButton;
         var item:ElvesItem = null;
         this.idList = [];
         super(585,475);
         this.isLive = true;
         this.allowDrag = true;
         setTitleImageData(UIManager.getUISkin("title_elves").bitmapData);
         bg = UIManager.getUISkin("group_bg");
         bg.width = 566;
         bg.height = 415;
         bg.x = 4;
         bg.y = 2;
         this.pane.addChild(bg);
         bg1 = UIManager.getUISkin("train_bg");
         bg1.x = 13;
         bg1.y = 7;
         bg1.width = 237;
         bg1.height = 400;
         this.pane.addChild(bg1);
         bg2 = UIManager.getUISkin("train_bg");
         bg2.x = 259;
         bg2.y = 7;
         bg2.width = 304;
         bg2.height = 336;
         this.pane.addChild(bg2);
         this.picIcon = new Icon();
         this.picIcon.x = 262;
         this.picIcon.y = 10;
         this.pane.addChild(this.picIcon);
         activateAllBtn = new Button("",null,120,UIManager.getMultiUISkin("activateAll"));
         activateAllBtn.x = 335;
         activateAllBtn.y = 359;
         activateAllBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.pane.addChild(activateAllBtn);
         this.itemList = [];
         len = int(XmlManager.elves_function.elves_function.length());
         i = 0;
         while(i < len)
         {
            item = new ElvesItem();
            item.x = this.theX;
            item.y = this.theY + this.space * i;
            this.pane.addChild(item);
            item.setData(XML(XmlManager.elves_function.elves_function[i]));
            this.itemList[i] = item;
            i++;
         }
         page = new PageNavigator();
         page.x = 66;
         page.y = 376;
         page.currentPage = 1;
         page.totalPage = 1;
         this.pane.addChild(page);
         barBorder = UIManager.getUISkin("pro_bg_battle");
         barBorder.width = 137;
         barBorder.x = 354;
         barBorder.y = 310;
         this.exp = new ProgressBar(UIManager.getUISkin("pro_blue"),null,132);
         this.exp.x = 357;
         this.exp.y = 313;
         this.exp.updateProgress(1,true);
         this.pane.addChild(this.exp);
         this.pane.addChild(barBorder);
         this._proTF = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this._proTF.y = barBorder.y - 2;
         this._proTF.x = 363;
         this._proTF.text = "";
         this.pane.addChild(this._proTF);
         this.levelTF = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.levelTF.x = 319;
         this.levelTF.y = 306;
         this.pane.addChild(this.levelTF);
         this.prevpageBtn = new Button("",null,60,UIManager.getMultiUISkin("leftBtn"));
         this.prevpageBtn.x = 265;
         this.prevpageBtn.y = 230;
         this.prevpageBtn.addEventListener(MouseEvent.CLICK,this.onPrevpageHandler);
         this.pane.addChild(this.prevpageBtn);
         this.nextpageBtn = new Button("",null,60,UIManager.getMultiUISkin("rightBtn"));
         this.nextpageBtn.x = 518;
         this.nextpageBtn.y = 230;
         this.nextpageBtn.addEventListener(MouseEvent.CLICK,this.onNextPageHandler);
         this.pane.addChild(this.nextpageBtn);
         currentrice = UIManager.getUISkin("currentPrice");
         currentrice.x = 435;
         currentrice.y = 31;
         this.pane.addChild(currentrice);
         originalPrice = UIManager.getUISkin("originalPrice");
         originalPrice.x = 441;
         originalPrice.y = 61;
         this.pane.addChild(originalPrice);
         this.numberSP = new UISprite();
         this.numberSP.x = 485;
         this.numberSP.y = 34;
         this.pane.addChild(this.numberSP);
         cha = UIManager.getUISkin("cha");
         cha.x = 465;
         cha.y = 98;
         addChild(cha);
         this.toolTipsSP = new UISprite();
         this.toolTipsSP.x = 315;
         this.toolTipsSP.y = 310;
         this.toolTipsSP.graphics.beginFill(16777215,0);
         this.toolTipsSP.graphics.drawRect(0,0,180,17);
         this.toolTipsSP.graphics.endFill();
         this.toolTipsSP.setSize(180,17);
         this.pane.addChild(this.toolTipsSP);
         AppFacade.instance.registerMediator(new ElvesMediator(this));
         showHander = this.showHandler;
         btn = new ImgButton(UIManager.getMultiUISkin("passwordLock"));
         btn.x = 260;
         btn.y = 35;
         btn.addEventListener(MouseEvent.CLICK,function(param1:MouseEvent):void
         {
            PackPassWordLockDataManager.getInstance().popUpLockWindow(true);
         });
         this.addChild(btn);
      }
      
      private function onPrevpageHandler(param1:MouseEvent) : void
      {
         var prevXmlList:XMLList = null;
         var event:MouseEvent = param1;
         prevXmlList = this.picList.(@level < ElvesManager.getInstance().current_mode);
         AppFacade.instance.sendNotification(NoticeConst.ELVES_UPDATEMODEL,int(prevXmlList[prevXmlList.length() - 1].@level));
      }
      
      private function onNextPageHandler(param1:MouseEvent) : void
      {
         var nextXmlList:XMLList = null;
         var event:MouseEvent = param1;
         nextXmlList = this.picList.(@level > ElvesManager.getInstance().current_mode);
         AppFacade.instance.sendNotification(NoticeConst.ELVES_UPDATEMODEL,int(nextXmlList[0].@level));
      }
      
      private function showHandler(param1:Object = null) : void
      {
         this.updatePanel();
      }
      
      public function currentPicHandler() : void
      {
         var nextXmlList:XMLList = null;
         var prevXmlList:XMLList = null;
         nextXmlList = this.picList.(@level > ElvesManager.getInstance().current_mode);
         prevXmlList = this.picList.(@level < ElvesManager.getInstance().current_mode);
         if(nextXmlList.length() > 0)
         {
            this.nextpageBtn.enabled = true;
         }
         else
         {
            this.nextpageBtn.enabled = false;
         }
         if(prevXmlList.length() > 0)
         {
            this.prevpageBtn.enabled = true;
         }
         else
         {
            this.prevpageBtn.enabled = false;
         }
      }
      
      private function drowCurrent(param1:int) : void
      {
         var _loc5_:UISkin = null;
         var _loc8_:String = null;
         var _loc2_:String = "" + param1;
         var _loc3_:int = 0;
         var _loc4_:int = 15;
         var _loc6_:int = _loc2_.length;
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = _loc2_.substring(_loc7_,_loc7_ + 1);
            _loc5_ = UIManager.getUISkin("e" + _loc8_);
            _loc5_.x = _loc3_ + _loc4_ * _loc7_;
            this.numberSP.addChild(_loc5_);
            _loc7_ += 1;
         }
      }
      
      private function drowOriginal(param1:int) : void
      {
         var _loc6_:UISkin = null;
         var _loc9_:String = null;
         var _loc2_:String = "" + param1;
         var _loc3_:int = 0;
         var _loc4_:int = 15;
         var _loc5_:int = 30;
         var _loc7_:int = _loc2_.length;
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc9_ = _loc2_.substring(_loc8_,_loc8_ + 1);
            _loc6_ = UIManager.getUISkin("o" + _loc9_);
            _loc6_.x = _loc3_ + _loc4_ * _loc8_;
            _loc6_.y = _loc5_;
            this.numberSP.addChild(_loc6_);
            _loc8_ += 1;
         }
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("elves.5"),this.discount,XmlManager.elves_function.elves_function[0].@day),function():void
         {
            if(MainData.getInstance().userData.gold_num >= int(discount))
            {
               AppFacade.instance.sendNotification(NoticeConst.ELVES_ICSTIME_ALL,[idList,discount]);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.53"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "runTime":2
               });
            }
         },null,0,true);
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      public function updatePanel() : void
      {
         var lens:int;
         var len:int = 0;
         var i:int = 0;
         var items:ElvesItem = null;
         var z:int = 0;
         var xmlList:XMLList = null;
         var item:ElvesItem = null;
         len = int(XmlManager.elves_function.elves_function.length());
         i = 0;
         while(i < len)
         {
            if(this.itemList[i] != null)
            {
               item = this.itemList[i];
            }
            else
            {
               item = new ElvesItem();
               this.pane.addChild(item);
               this.itemList[i] = item;
            }
            item.x = this.theX;
            item.y = this.theY + this.space * i;
            item.setData(XML(XmlManager.elves_function.elves_function[i]));
            i++;
         }
         this.levelTF.text = "Lv." + ElvesManager.getInstance().level;
         this._proTF.text = "Exp " + ElvesManager.getInstance().levelExp + "/" + ElvesManager.getInstance().getNextLevelNeedExp();
         this.exp.updateProgress(ElvesManager.getInstance().levelExp / ElvesManager.getInstance().getNextLevelNeedExp(),true);
         lens = int(this.itemList.length);
         this.cost = 0;
         this.discount = 0;
         this.idList = [];
         while(z < lens)
         {
            items = this.itemList[z];
            if(items.isOpen)
            {
               this.idList[this.idList.length] = items.id;
               this.cost += items.cost;
               this.discount += items.discount;
            }
            z++;
         }
         clearAllChild(this.numberSP);
         this.drowCurrent(this.discount);
         this.drowOriginal(this.cost);
         this.picList = ElvesManager.getInstance().getAllPic();
         if(this.picList.length() <= 1)
         {
            this.nextpageBtn.enabled = false;
            this.prevpageBtn.enabled = false;
         }
         else
         {
            this.nextpageBtn.enabled = true;
            this.prevpageBtn.enabled = true;
         }
         this.currentPicHandler();
         this.picIcon.setData("bitmaps/elves/" + XmlManager.elves_level.elves_level.(@level == ElvesManager.getInstance().current_mode)[0].@picture);
         xmlList = XmlManager.elves_level.elves_level.(@level > ElvesManager.getInstance().level && @picture != "");
         if(xmlList.length() > 0)
         {
            this.toolTipsSP.setToolTip(StringUtil.substitute(Globalization.getString("elves.9"),xmlList[0].@level));
         }
         else
         {
            this.toolTipsSP.unSetToolTip();
         }
      }
   }
}

