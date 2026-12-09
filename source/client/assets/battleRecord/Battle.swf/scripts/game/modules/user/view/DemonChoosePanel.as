package game.modules.user.view
{
   import flash.display.Sprite;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.user.mediator.DemonChooseMediator;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   
   public class DemonChoosePanel extends PopUpWindow
   {
      
      public static const NAME:String = "DemonChoosePanel";
      
      private var _spiritCompSp:Sprite;
      
      private var _btn_page:PageNavigator;
      
      private var MAX_PAGE_NUM:int = 3;
      
      private var spiritIdArr:Array = [];
      
      private var _heroId:int;
      
      public function DemonChoosePanel()
      {
         super(660,493);
         setTitleImageData(UIManager.getUISkin("spiritLittleTitle").bitmapData,-16);
         var _loc1_:UISkin = UIManager.getUISkin("pet_natureSkill_upbg");
         _loc1_.setSize(650,447);
         _loc1_.x = -3;
         pane.addChild(_loc1_);
         this._spiritCompSp = new Sprite();
         addChild(this._spiritCompSp);
         this._spiritCompSp.x = 20;
         this._spiritCompSp.y = 90;
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 280;
         this._btn_page.y = 450;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         AppFacade.instance.registerMediator(new DemonChooseMediator(this));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this.spiritIdArr);
      }
      
      public function setData(param1:Array, param2:int) : void
      {
         this.spiritIdArr = param1;
         this._heroId = param2;
         this._btn_page.init(1,Math.ceil(param1.length / this.MAX_PAGE_NUM));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc7_:SpiritLittleCompItem = null;
         while(this._spiritCompSp.numChildren > 0)
         {
            this._spiritCompSp.removeChildAt(0);
         }
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.MAX_PAGE_NUM;
         var _loc4_:int = _loc2_ * this.MAX_PAGE_NUM;
         var _loc6_:int = 0;
         while(_loc3_ < _loc4_)
         {
            if(this.spiritIdArr[_loc3_])
            {
               _loc7_ = new SpiritLittleCompItem();
               _loc7_.setSpiritData(this.spiritIdArr[_loc3_],this._heroId);
               _loc7_.x = _loc6_ - 20;
               this._spiritCompSp.addChild(_loc7_);
               _loc6_ += 200;
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(DemonChooseMediator.NAME);
      }
   }
}

