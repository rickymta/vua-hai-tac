package choiceness.mvc.view.donate
{
   import choiceness.mvc.mediator.DonateBagMediator;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   
   public class DonateBag extends UISprite implements IDropable
   {
      
      public var capacityTxt:Label;
      
      public var _container:ScrollPane;
      
      private var _bagList:Array;
      
      private var _slots:Vector.<Slot>;
      
      private var _tab_bg:UISkin;
      
      private var bottomSp:UISprite;
      
      public var box:UIBox;
      
      public function DonateBag()
      {
         super();
         this.box = new UIBox();
         this.box.styleToLine(6);
         this.box.x = 8;
         this.box.y = 8;
         this.isLive = false;
         this._bagList = [];
         this._slots = new Vector.<Slot>();
         this._container = new ScrollPane(315,111);
         this.addChild(this._container);
         this.initSlots(this._container,this._slots);
         this._container.addToPane(this.box);
         AppFacade.instance.registerMediator(new DonateBagMediator(this));
      }
      
      public function get bagList() : Array
      {
         return this._bagList;
      }
      
      public function get slots() : Vector.<Slot>
      {
         return this._slots;
      }
      
      private function initSlots(param1:ScrollPane, param2:Vector.<Slot>) : void
      {
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.setSize(315,110);
         param1.addChildAt(_loc3_,0);
         param1.nowUpdateUI();
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(DonateBagMediator.NAME);
      }
   }
}

