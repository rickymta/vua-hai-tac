package digtreasuremodule.mvc.view.components
{
   import digtreasuremodule.mvc.controller.DataCommonReadyCommand;
   import digtreasuremodule.mvc.controller.StartupCommand;
   import digtreasuremodule.mvc.model.DataProxy;
   import digtreasuremodule.mvc.model.ServiceProxy;
   import digtreasuremodule.mvc.view.DigTreasureMediator;
   import digtreasuremodule.mvc.view.utils.GL;
   import digtreasuremodule.mvc.view.utils.TextureName;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.manager.AssetManager;
   import game.manager.MouseManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   import util.VectorUtilities;
   
   public class DigTreasureComp extends PopUpWindow
   {
      
      public static const DIG_AREA:String = "digArea";
      
      private var _facade:AppFacade;
      
      private var _digArea:UISprite;
      
      private var _arrows:Vector.<ImgButton>;
      
      private var _cumulative:Label;
      
      private var _remainderNoGold:Label;
      
      private var _remainderGold:Label;
      
      private var _batchComp:BatchComp;
      
      private var _goodsComp:GoodsComp;
      
      private var _openBox:MovieClip;
      
      private var _openBoxPT:Point;
      
      public function DigTreasureComp()
      {
         super(860,522);
         isLive = false;
      }
      
      private function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.DIG_TREASURE_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.DIG_TREASURE_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.DIG_TREASURE_STARTUP,this);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         setTitleImageData(UIManager.getUISkin(TextureName.TITLE_DIG).bitmapData,-10);
         this._initMVC();
      }
      
      public function setEventTime(param1:String) : void
      {
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.TEXT_BG_2)) as UISkin;
         _loc2_.x = 28;
         _loc2_.y = 36;
         _loc2_.setSize(544,30);
         var _loc3_:Label = addChild(new Label("",TextFormatLib.format_verdana_0xffed89_14px)) as Label;
         _loc3_.htmlText = param1;
         _loc3_.x = 28;
         _loc3_.y = 38;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = 544;
      }
      
      public function setTreasureMap(param1:Array) : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:AutoLoadBmp = null;
         var _loc9_:int = 0;
         this._digArea = addChild(new UISprite()) as UISprite;
         this._digArea.x = 12;
         this._digArea.y = 72;
         this._digArea.mouseChildren = false;
         this._digArea.name = DigTreasureComp.DIG_AREA;
         var _loc2_:UISkin = this._digArea.addChild(UIManager.getUISkin(TextureName.GROUP_BG)) as UISkin;
         _loc2_.setSize(580,424);
         var _loc3_:UISprite = this._digArea.addChild(new UISprite()) as UISprite;
         var _loc6_:int = int(param1.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = _loc3_.addChild(AssetManager.getMc(TextureName.MAPS + param1[_loc7_])) as MovieClip;
            _loc4_.x = 2;
            _loc4_.y = 2;
            if(_loc7_)
            {
               _loc4_.visible = false;
               _loc4_.gotoAndStop(1);
            }
            _loc5_ = _loc3_.addChild(new AutoLoadBmp("bitmaps/digTreasure/" + param1[_loc7_] + ".png")) as AutoLoadBmp;
            _loc5_.x = 6;
            _loc5_.y = 4;
            _loc7_++;
         }
         var _loc8_:Vector.<String> = VectorUtilities.getFixedString([TextureName.BTN_LEFT,TextureName.BTN_RIGHT]);
         if(_loc6_ > 1)
         {
            this._arrows = new Vector.<ImgButton>(2,true);
            _loc9_ = 0;
            while(_loc9_ < 2)
            {
               this._arrows[_loc9_] = addChild(new ImgButton(UIManager.getMultiUISkin(_loc8_[_loc7_]))) as ImgButton;
               this._arrows[_loc9_].x = _loc9_ * 535 + 26;
               this._arrows[_loc9_].y = 232;
               this._arrows[_loc9_].name = _loc8_[_loc7_];
               if(_loc9_ == 0)
               {
                  this._arrows[_loc9_].enabled = false;
               }
               _loc9_++;
            }
         }
      }
      
      public function switchTreasureMap(param1:int, param2:int) : void
      {
         var _loc3_:UISprite = this._digArea.getChildAt(1) as UISprite;
         var _loc4_:int = _loc3_.numChildren - 1;
         var _loc5_:MovieClip = _loc3_.getChildAt(param1) as MovieClip;
         var _loc6_:MovieClip = _loc3_.getChildAt(param2) as MovieClip;
         _loc5_.visible = false;
         _loc5_.gotoAndStop(1);
         _loc6_.visible = true;
         _loc6_.gotoAndPlay(1);
         if(param2 == 0)
         {
            this._arrows[0].enabled = false;
            this._arrows[1].enabled = true;
         }
         else if(param2 == _loc4_)
         {
            this._arrows[0].enabled = true;
            this._arrows[1].enabled = false;
         }
         else
         {
            this._arrows[0].enabled = true;
            this._arrows[1].enabled = true;
         }
      }
      
      public function setGoldPrompt(param1:String) : void
      {
         var _loc2_:Label = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         _loc2_.htmlText = param1;
         _loc2_.x = 218;
         _loc2_.y = 497;
      }
      
      public function setGoods(param1:Array) : void
      {
         var _loc5_:Slot = null;
         var _loc6_:SlotTemplete = null;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(TextureName.PANE_BG)) as UISkin;
         _loc2_.x = 598;
         _loc2_.y = 36;
         _loc2_.setSize(248,240);
         var _loc3_:Label = addChild(new Label(Globalization.getString(GL.TREASURE),TextFormatLib.format_0xebce82_12px)) as Label;
         _loc3_.x = 598;
         _loc3_.y = 36;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = 248;
         var _loc4_:UIBox = new UIBox();
         _loc4_.lineMaxChildrenNumber = 4;
         _loc4_.rowSpace = 5;
         var _loc7_:int = int(param1.length);
         var _loc8_:int = 0;
         while(_loc8_ < _loc7_)
         {
            _loc5_ = new Slot();
            _loc6_ = new SlotTemplete();
            _loc6_.tempID = param1[_loc8_];
            _loc5_.setItem(_loc6_,false,false,false,false);
            _loc4_.addChild(_loc5_);
            _loc8_++;
         }
         var _loc9_:ScrollPane = addChild(new ScrollPane(225,200)) as ScrollPane;
         _loc9_.x = 612;
         _loc9_.y = 65;
         _loc9_.addToPane(_loc4_);
      }
      
      public function initInfo(param1:Array, param2:int) : void
      {
         var _loc4_:Vector.<Label> = null;
         var _loc5_:UISkin = null;
         var _loc3_:UISkin = addChild(UIManager.getUISkin(TextureName.PANE_BG_LIGHT)) as UISkin;
         _loc3_.x = 596;
         _loc3_.y = 275;
         _loc3_.setSize(252,222);
         switch(param2)
         {
            case 0:
               this._cumulative = addChild(new Label("",TextFormatLib.format_0xffed89_14px)) as Label;
               this._remainderNoGold = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
               _loc4_ = Vector.<Label>([this._cumulative,this._remainderNoGold]);
               break;
            case 1:
               this._remainderNoGold = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
               this._remainderGold = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
               _loc4_ = Vector.<Label>([this._remainderNoGold,this._remainderGold]);
         }
         var _loc6_:int = int(_loc4_.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_[_loc7_].htmlText = param1[_loc7_];
            _loc4_[_loc7_].x = 606;
            _loc4_[_loc7_].y = 290 + _loc7_ * 34;
            _loc4_[_loc7_].autoSize = TextFieldAutoSize.CENTER;
            _loc4_[_loc7_].width = 232;
            _loc5_ = addChild(UIManager.getUISkin(TextureName.LINE2)) as UISkin;
            _loc5_.x = 606;
            _loc5_.y = _loc4_[_loc7_].y + _loc4_[_loc7_].height + 6;
            _loc5_.setSize(232,2);
            _loc7_++;
         }
         var _loc8_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(TextureName.BTN_BATCH))) as ImgButton;
         _loc8_.x = 616;
         _loc8_.y = 416;
         _loc8_.name = TextureName.BTN_BATCH;
         var _loc9_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin(TextureName.BTN_HELP))) as ImgButton;
         _loc9_.x = 780;
         _loc9_.y = 420;
         _loc9_.name = TextureName.BTN_HELP;
      }
      
      public function addOpenBox() : void
      {
         if(this._openBox == null)
         {
            this._openBox = AssetManager.getMc(TextureName.OPEN_BOX);
            this._openBox.gotoAndStop(1);
            this._openBoxPT = null;
         }
         if(this._openBoxPT)
         {
            this._openBox.x = this._openBoxPT.x;
            this._openBox.y = this._openBoxPT.y;
         }
         else
         {
            this._openBox.x = this._digArea.x + (this._digArea.width >> 1);
            this._openBox.y = this._digArea.y + (this._digArea.height >> 1) - 50;
         }
         addChild(this._openBox);
      }
      
      public function removOpenBoxAddGoods(param1:Vector.<Vector.<String>>) : void
      {
         this._openBox.gotoAndStop(1);
         removeChild(this._openBox);
         if(this._goodsComp == null)
         {
            this._goodsComp = new GoodsComp(param1);
         }
         else
         {
            this._goodsComp.updateData(param1);
         }
         PopUpCenter.addPopUp(GoodsComp.NAME,this._goodsComp,true,true);
      }
      
      public function kill() : void
      {
         this._facade.removeMultiCommand(NoticeConst.GROUP_SWITCH_STARTUP,NoticeConst.GROUP_SWITCH_DATA_COMMON_READY);
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(DigTreasureMediator.NAME);
         MouseManager.ins.setState(MouseManager.state_none);
         if(this._batchComp)
         {
            this._batchComp.isLive = false;
            if(this._batchComp.isShow)
            {
               this._batchComp.close();
            }
            else
            {
               this._batchComp.dispose();
            }
         }
         if(this._goodsComp)
         {
            this._goodsComp.isLive = false;
            if(this._goodsComp.isShow)
            {
               this._goodsComp.close();
            }
            else
            {
               this._goodsComp.dispose();
            }
         }
         if(this._openBox)
         {
            if(this._openBox.parent)
            {
               this._openBox.parent.removeChild(this._openBox);
            }
            this._openBox = null;
         }
      }
      
      override public function show(param1:Object) : void
      {
         this._setup();
         super.show(param1);
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      public function get digArea() : UISprite
      {
         return this._digArea;
      }
      
      public function get remainderGold() : Label
      {
         return this._remainderGold;
      }
      
      public function get remainderNoGold() : Label
      {
         return this._remainderNoGold;
      }
      
      public function get cumulative() : Label
      {
         return this._cumulative;
      }
      
      public function get batchComp() : BatchComp
      {
         return this._batchComp;
      }
      
      public function set batchComp(param1:BatchComp) : void
      {
         this._batchComp = param1;
      }
      
      public function get goodsComp() : GoodsComp
      {
         return this._goodsComp;
      }
      
      public function set goodsComp(param1:GoodsComp) : void
      {
         this._goodsComp = param1;
      }
      
      public function get openBox() : MovieClip
      {
         return this._openBox;
      }
      
      public function set openBox(param1:MovieClip) : void
      {
         this._openBox = param1;
      }
      
      public function get openBoxPT() : Point
      {
         return this._openBoxPT;
      }
      
      public function set openBoxPT(param1:Point) : void
      {
         this._openBoxPT = param1;
      }
   }
}

