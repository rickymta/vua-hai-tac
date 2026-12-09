package blacksmith.ui
{
   import blacksmith.mediator.TreasureSealTransferMediator;
   import blacksmith.ui.treasureRefresh.TreasureEquipList;
   import blacksmith.ui.treasureRefresh.TreasureTransferPanel;
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class TreasureSealTransferWin extends PopUpWindow
   {
      
      public var heroList:HeroListPanel;
      
      public var treasureEquipmentList:TreasureEquipList;
      
      public var unuseEquipment:UnusedEquipmentList;
      
      public var treasureTransferPanel:TreasureTransferPanel;
      
      private var _selectSlot:Slot;
      
      public var isHeroTreasure:Boolean;
      
      public function TreasureSealTransferWin()
      {
         super(890,518);
         setTitleImageData(AssetManager.getImgData("title_seal_transfer"));
         this.isLive = false;
         this.heroList = new HeroListPanel(320,292);
         this.heroList.x = 7;
         pane.addChild(this.heroList);
         this.treasureEquipmentList = new TreasureEquipList(320);
         pane.addChild(this.treasureEquipmentList);
         this.treasureEquipmentList.x = 126;
         this.unuseEquipment = new UnusedEquipmentList(231,140,4,2,0,Globalization.getString("treasureSmith.41"));
         pane.addChild(this.unuseEquipment);
         this.unuseEquipment.x = 7;
         this.unuseEquipment.y = this.heroList.height + 6;
         this.treasureTransferPanel = new TreasureTransferPanel();
         this.treasureTransferPanel.x = 245;
         pane.addChild(this.treasureTransferPanel);
         AppFacade.instance.registerMediator(new TreasureSealTransferMediator(this));
      }
      
      override public function get posHeight() : Number
      {
         return 518;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(TreasureSealTransferMediator.NAME);
      }
   }
}

