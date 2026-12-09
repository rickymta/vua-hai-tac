package display.warInfo
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class BillboardForTW extends UISprite
   {
      
      public var backSkin:UISkin;
      
      public var skinLine1:UISkin;
      
      public var skinLine2:UISkin;
      
      public var skinLine3:UISkin;
      
      public var skinV1:UISkin;
      
      public var skinV2:UISkin;
      
      public var skinV3:UISkin;
      
      public var skinV4:UISkin;
      
      public var skinV5:UISkin;
      
      public var paiming:Label;
      
      public var wanJiaMingChengLabel:Label;
      
      public var lianShengCiShu:Label;
      
      public var gongShouFang:Label;
      
      public var top1:BillBoardRenderItemOfTW;
      
      public var top2:BillBoardRenderItemOfTW;
      
      public var top3:BillBoardRenderItemOfTW;
      
      public var top4:BillBoardRenderItemOfTW;
      
      public var top5:BillBoardRenderItemOfTW;
      
      public function BillboardForTW()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.skinLine1 = UIManager.getUISkin("split_vertical");
         this.skinLine1.x = 35;
         this.skinLine1.y = 0;
         this.skinLine1.width = 2;
         this.skinLine1.height = 125;
         this.addChild(this.skinLine1);
         this.skinLine2 = UIManager.getUISkin("split_vertical");
         this.skinLine2.x = 135;
         this.skinLine2.y = 0;
         this.skinLine2.width = 2;
         this.skinLine2.height = 125;
         this.addChild(this.skinLine2);
         this.skinLine3 = UIManager.getUISkin("split_vertical");
         this.skinLine3.x = 193;
         this.skinLine3.y = 0;
         this.skinLine3.width = 2;
         this.skinLine3.height = 125;
         this.addChild(this.skinLine3);
         this.skinV1 = UIManager.getUISkin("split_line2");
         this.skinV1.x = 0;
         this.skinV1.y = 21;
         this.skinV1.width = 240;
         this.skinV1.height = 2;
         this.addChild(this.skinV1);
         this.skinV2 = UIManager.getUISkin("split_line2");
         this.skinV2.x = 0;
         this.skinV2.y = 41;
         this.skinV2.width = 240;
         this.skinV2.height = 2;
         this.addChild(this.skinV2);
         this.skinV3 = UIManager.getUISkin("split_line2");
         this.skinV3.x = 0;
         this.skinV3.y = 61;
         this.skinV3.width = 240;
         this.skinV3.height = 2;
         this.addChild(this.skinV3);
         this.skinV4 = UIManager.getUISkin("split_line2");
         this.skinV4.x = 0;
         this.skinV4.y = 81;
         this.skinV4.width = 240;
         this.skinV4.height = 2;
         this.addChild(this.skinV4);
         this.skinV5 = UIManager.getUISkin("split_line2");
         this.skinV5.x = 0;
         this.skinV5.y = 101;
         this.skinV5.width = 240;
         this.skinV5.height = 2;
         this.addChild(this.skinV5);
         this.paiming = new Label(Globalization.getString("Globalization.189"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.paiming.x = 6;
         this.paiming.y = 4;
         this.addChild(this.paiming);
         this.wanJiaMingChengLabel = new Label(Globalization.getString("teamwar.15"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.wanJiaMingChengLabel.x = 59;
         this.wanJiaMingChengLabel.y = 4;
         this.addChild(this.wanJiaMingChengLabel);
         this.lianShengCiShu = new Label(Globalization.getString("teamwar.1"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.lianShengCiShu.x = 139;
         this.lianShengCiShu.y = 4;
         this.addChild(this.lianShengCiShu);
         this.gongShouFang = new Label(Globalization.getString("teamwar.2"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.gongShouFang.x = 195;
         this.gongShouFang.y = 4;
         this.addChild(this.gongShouFang);
         if(!this.top1)
         {
            this.top1 = new BillBoardRenderItemOfTW();
         }
         if(!this.top1.parent)
         {
            this.addChild(this.top1);
         }
         if(!this.top2)
         {
            this.top2 = new BillBoardRenderItemOfTW();
         }
         if(!this.top2.parent)
         {
            this.addChild(this.top2);
         }
         if(!this.top3)
         {
            this.top3 = new BillBoardRenderItemOfTW();
         }
         if(!this.top3.parent)
         {
            this.addChild(this.top3);
         }
         if(!this.top4)
         {
            this.top4 = new BillBoardRenderItemOfTW();
         }
         if(!this.top4.parent)
         {
            this.addChild(this.top4);
         }
         if(!this.top5)
         {
            this.top5 = new BillBoardRenderItemOfTW();
         }
         if(!this.top5.parent)
         {
            this.addChild(this.top5);
         }
         var _loc1_:uint = 1;
         while(_loc1_ <= 5)
         {
            this["top" + _loc1_].x = this["skinV" + _loc1_].x;
            this["top" + _loc1_].y = this["skinV" + _loc1_].y;
            _loc1_++;
         }
      }
      
      private function removeUI() : void
      {
         if(this.top1)
         {
            DisplayHelper.removeFromStage(this.top1);
            this.top1.dispose();
            this.top1 = null;
         }
         if(this.top2)
         {
            DisplayHelper.removeFromStage(this.top2);
            this.top2.dispose();
            this.top2 = null;
         }
         if(this.top3)
         {
            DisplayHelper.removeFromStage(this.top3);
            this.top3.dispose();
            this.top3 = null;
         }
         if(this.top4)
         {
            DisplayHelper.removeFromStage(this.top4);
            this.top4.dispose();
            this.top4 = null;
         }
         if(this.top5)
         {
            DisplayHelper.removeFromStage(this.top5);
            this.top5.dispose();
            this.top5 = null;
         }
      }
      
      public function reset() : void
      {
         if(this.top1)
         {
            this.top1.reset();
         }
         if(this.top2)
         {
            this.top2.reset();
         }
         if(this.top3)
         {
            this.top3.reset();
         }
         if(this.top4)
         {
            this.top4.reset();
         }
         if(this.top5)
         {
            this.top5.reset();
         }
      }
   }
}

