package game.modules.user.view.HeroInfoBoard.heroInfoPanel.friut
{
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   
   public class FriutToolTip extends AbToolTipContainer
   {
      
      private var friutData:Object;
      
      private var addLiliang:Label;
      
      private var addMinJie:Label;
      
      private var addZhili:Label;
      
      private var fname:Label;
      
      private var container:UIBox;
      
      public function FriutToolTip(param1:UISkin = null)
      {
         super(param1);
         this.addUI();
      }
      
      override public function show(param1:Object = null) : void
      {
         this.friutData = param1;
         if(!this.friutData)
         {
         }
      }
      
      override public function dispose() : void
      {
         this.removeUI();
         super.dispose();
      }
      
      protected function addUI() : void
      {
         this.resizeBackGroundSize(90,110);
         if(!this.container)
         {
            this.container = new UIBox();
         }
         if(!this.container.parent)
         {
            this.addChild(this.container);
         }
         this.container.x = 10;
         this.container.y = 5;
         this.container.styleToRow();
         this.container.lineSpace = 5;
         if(!this.fname)
         {
            this.fname = new Label("Trái toàn năng");
         }
         if(!this.addLiliang)
         {
            this.addLiliang = new Label("Sức mạnh + 10");
         }
         if(!this.addMinJie)
         {
            this.addMinJie = new Label("Nhanh nhẹn + 10");
         }
         if(!this.addZhili)
         {
            this.addZhili = new Label("Trí lực + 10");
         }
         !this.fname.parent && this.container.addChild(this.fname);
         !this.addLiliang.parent && this.container.addChild(this.addLiliang);
         !this.addMinJie.parent && this.container.addChild(this.addMinJie);
         !this.addZhili.parent && this.container.addChild(this.addZhili);
      }
      
      protected function removeUI() : void
      {
         DisplayHelper.removeFromStage(this.addLiliang);
         DisplayHelper.removeFromStage(this.addMinJie);
         DisplayHelper.removeFromStage(this.addZhili);
         DisplayHelper.removeFromStage(this.container);
      }
   }
}

