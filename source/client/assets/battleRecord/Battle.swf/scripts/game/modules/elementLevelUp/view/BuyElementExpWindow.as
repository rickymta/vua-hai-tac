package game.modules.elementLevelUp.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.elementLevelUp.proxy.ElementLevelUpProxy;
   import game.modules.elementLevelUp.view.component.BuyElementExpMC;
   import game.mvc.AppFacade;
   import game.xmlParsers.elementLevelUp.ElementLevelUpManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class BuyElementExpWindow extends PopUpWindow
   {
      
      public static var winWidth:int = 455;
      
      public static const HEIGHT:int = 262;
      
      public static const NAME:String = "game.modules.elementLevelUp.view.BuyElementExpWindow";
      
      private var _buysMcArr:Array = [];
      
      private var _elementLable:Label;
      
      private var _buyItemNums:int;
      
      private var _selectMc:BuyElementExpMC;
      
      public var buyHandler:Function;
      
      public function BuyElementExpWindow(param1:int)
      {
         if(param1 == 1)
         {
            winWidth = 125;
         }
         else if(param1 == 2)
         {
            winWidth = 255;
         }
         else if(param1 == 3)
         {
            winWidth = 355;
         }
         super(winWidth,HEIGHT);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("buyElementExpTitle").bitmapData,-20);
         this._buyItemNums = param1;
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc2_.setSize(winWidth - 25,170);
         _loc2_.x = 8;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.setSize(232,30);
         _loc3_.x = winWidth - _loc3_.width >> 1;
         _loc3_.y = 174;
         pane.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("elementExpIcon");
         _loc4_.x = _loc3_.x + 60;
         _loc4_.y = 179;
         pane.addChild(_loc4_);
         this._elementLable = new Label("",TextFormatLib.format_verdana_0xFFF600_12px);
         this._elementLable.x = _loc3_.x + 100;
         this._elementLable.y = 178;
         pane.addChild(this._elementLable);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:BuyElementExpMC = null;
         var _loc1_:ElementLevelUpProxy = AppFacade.instance.retrieveProxy(ElementLevelUpProxy.NAME) as ElementLevelUpProxy;
         this._elementLable.text = String(_loc1_.elementExp);
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this._buyItemNums)
         {
            _loc2_ = _loc3_ + 1;
            _loc4_ = new BuyElementExpMC(ElementLevelUpManager.getBuyExpInfo(_loc2_),_loc2_);
            _loc4_.x = 26 + _loc3_ * 100;
            _loc4_.y = 20;
            pane.addChild(_loc4_);
            this._buysMcArr.push(_loc4_);
            _loc4_.buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyClickHandler);
            _loc3_++;
         }
      }
      
      private function onBuyClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = BuyElementExpMC(param1.target.parent).gradeId;
         this._selectMc = BuyElementExpMC(param1.target.parent);
         this.buyHandler && this.buyHandler(_loc2_);
      }
      
      public function updateExp(param1:Number) : void
      {
         this._elementLable.text = String(param1);
         this._selectMc && this._selectMc.updateTipsTxt();
      }
   }
}

