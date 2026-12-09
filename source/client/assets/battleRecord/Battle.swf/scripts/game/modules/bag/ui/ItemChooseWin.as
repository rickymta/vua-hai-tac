package game.modules.bag.ui
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ItemChooseWin extends PopUpWindow
   {
      
      public static const NAME:String = "ItemChooseWin";
      
      public var box:UIBox;
      
      public var okFun:Function;
      
      public var itemArr:Array = [];
      
      public var getItemBtn:Button;
      
      public var clearBtn:Button;
      
      public var itemData:Object;
      
      public var chooseItemId:int;
      
      private var scrollPane:ScrollPane;
      
      public var _container:UISprite;
      
      public function ItemChooseWin()
      {
         super(337,257);
         var _loc1_:Label = new Label(Globalization.getString("itemChoose.1"),TextFormatLib.format_0xFFF5CE_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 133;
         _loc1_.y = 1;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(294,170);
         _loc2_.x = 20;
         _loc2_.y = 38;
         addChild(_loc2_);
         this.scrollPane = new ScrollPane(315,160);
         this.addChild(this.scrollPane);
         this._container = new UISprite();
         this.scrollPane.x = -9;
         this.scrollPane.y = 42;
         this.scrollPane.addToPane(this._container);
         this.scrollPane.updateUI();
         this.box = new UIBox();
         this.box.x = 20;
         this.box.y = -15;
         this.box.rowMaxChildrenNumber = 2;
         this.box.lineMaxChildrenNumber = 4;
         this.box.rowSpace = 20;
         this.box.lineSpace = 10;
         this._container.addChild(this.box);
         this.getItemBtn = new Button(Globalization.getString("itemChoose.2"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("btn_normal"));
         this.getItemBtn.x = 70;
         this.getItemBtn.y = 214;
         addChild(this.getItemBtn);
         this.getItemBtn.addEventListener(MouseEvent.CLICK,this.getItemHandler);
         this.clearBtn = new Button(Globalization.getString("petSkillPill.6"),TextFormatLib.format_0xFFB932_12px_songti,70,UIManager.getMultiUISkin("btn_normal"));
         this.clearBtn.x = 190;
         this.clearBtn.y = 214;
         addChild(this.clearBtn);
         this.clearBtn.addEventListener(MouseEvent.CLICK,this.clearHandler);
      }
      
      private function getItemHandler(param1:MouseEvent) : void
      {
         this.okFun && this.okFun(this.itemData,this.chooseItemId);
      }
      
      private function clearHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:ItemSingle = null;
         while(this.box.numChildren > 0)
         {
            this.box.removeChildAt(0);
         }
         this.okFun = param1.func;
         this.itemData = param1.data;
         this.itemArr = String(param1.choose).split(",");
         this.chooseItemId = String(this.itemArr[0]).split("|")[0];
         var _loc2_:int = 0;
         while(_loc2_ < this.itemArr.length)
         {
            _loc3_ = new ItemSingle();
            _loc3_.setData(this.itemArr[_loc2_],_loc2_);
            _loc3_.addEventListener(MouseEvent.CLICK,this.chooseHandler);
            this.box.addChild(_loc3_);
            _loc2_++;
         }
      }
      
      private function chooseHandler(param1:MouseEvent) : void
      {
         this.chooseItemId = int(param1.currentTarget.itemId);
         (param1.currentTarget as ItemSingle).chooseBtn.isCheck = true;
      }
   }
}

