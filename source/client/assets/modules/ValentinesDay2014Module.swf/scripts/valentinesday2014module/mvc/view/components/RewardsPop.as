package valentinesday2014module.mvc.view.components
{
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class RewardsPop extends PopUpWindow
   {
      
      public static const NAME:String = "valentinesday2014module.mvc.view.components.RewardsPop";
      
      public function RewardsPop()
      {
         var slotBg:UISkin = null;
         var itemStr:String = null;
         var items:Array = null;
         var _scrollPane:ScrollPane = null;
         var box:UIBox = null;
         var slot:Slot = null;
         var slotItem:SlotTemplete = null;
         var i:int = 0;
         super(376,275);
         title = Globalization.getString("ValentinesDay2014Module.7");
         pane.y -= 10;
         slotBg = UIManager.getUISkin("group_bg");
         slotBg.setSize(356,210);
         slotBg.x = 5;
         slotBg.y = 38 - 25;
         pane.addChild(slotBg);
         itemStr = XmlManager.chrismasWelfare.children().(@type == 5).attribute("dropitems");
         items = itemStr.split("|");
         _scrollPane = new ScrollPane(346,184);
         _scrollPane.x = 10;
         _scrollPane.y = 25;
         box = new UIBox();
         box.lineMaxChildrenNumber = 5;
         box.rowSpace = 18;
         box.x = 10;
         i = 0;
         while(i < items.length)
         {
            slot = new Slot();
            slotItem = new SlotTemplete();
            slotItem.tempID = int(items[i]);
            slot.setItem(slotItem,false,false,false,false);
            box.addChild(slot);
            i++;
         }
         _scrollPane.addToPane(box);
         pane.addChild(_scrollPane);
      }
   }
}

