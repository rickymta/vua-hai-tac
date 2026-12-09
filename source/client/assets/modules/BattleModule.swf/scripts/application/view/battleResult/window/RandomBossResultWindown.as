package application.view.battleResult.window
{
   import application.view.battleResult.BattleResultGainEquipList;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import model.GameResultModel;
   import mx.utils.StringUtil;
   import sourceManager.SourceManager;
   import util.Globalization;
   
   public class RandomBossResultWindown extends ShenYuanFuBen
   {
      
      public var labelOfItem:Label;
      
      public var itemBackSkin:UISkin;
      
      public var gainEquip:BattleResultGainEquipList;
      
      public var awardLabel:Label;
      
      private var labelItemSkin:UISkin;
      
      public function RandomBossResultWindown()
      {
         super();
         this.setSize(this.width,379);
         if(!this.labelItemSkin)
         {
            this.labelItemSkin = UIManager.getUISkin("title_bg_2");
         }
         if(!this.labelItemSkin.parent)
         {
            this.pane.addChild(this.labelItemSkin);
            this.labelItemSkin.width = 70;
            this.labelItemSkin.y = 225;
            this.labelItemSkin.x = 4;
         }
         if(!this.labelOfItem)
         {
            this.labelOfItem = new Label(Globalization.getString("battle.bloodwar.4"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         }
         if(!this.labelOfItem.parent)
         {
            this.labelOfItem.y = 229;
            this.labelOfItem.x = 5;
            this.pane.addChild(this.labelOfItem);
         }
         addChild(this.awardLabel = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]));
         this.awardLabel.x = 25;
         this.awardLabel.y = 250;
         this.awardLabel.width = 310;
         this.awardLabel.wordWrap = true;
         if(!this.itemBackSkin)
         {
            this.itemBackSkin = SourceManager.instance.getSkinByName("battle_text_BG");
            this.itemBackSkin.width = 320;
            this.itemBackSkin.height = 84;
            this.itemBackSkin.x = 26;
            this.itemBackSkin.y = 250;
         }
         if(!this.itemBackSkin.parent)
         {
            this.pane.addChild(this.itemBackSkin);
         }
         if(!this.gainEquip)
         {
            this.gainEquip = new BattleResultGainEquipList();
            this.gainEquip.x = 19;
            this.gainEquip.y = 250;
         }
         if(!this.gainEquip.parent)
         {
            this.addChild(this.gainEquip);
         }
         this.replayeButton.y = this.quitButton.y = 344;
      }
      
      public function setAward(param1:Object) : void
      {
         var _loc2_:Array = [];
         if(param1.hasOwnProperty("belly") && param1.belly != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.76"),param1.belly));
         }
         if(param1.hasOwnProperty("experience") && param1.experience != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.77"),param1.experience));
         }
         if(param1.hasOwnProperty("prestige") && param1.prestige != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.78"),param1.prestige));
         }
         if(param1.hasOwnProperty("energy") && param1.energy != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.79"),param1.energy));
         }
         if(param1.hasOwnProperty("elment") && param1.elment != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.80"),param1.elment));
         }
         if(param1.hasOwnProperty("star") && param1.star != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.81"),param1.star));
         }
         if(param1.hasOwnProperty("gold") && param1.gold != 0)
         {
            _loc2_.push(StringUtil.substitute(Globalization.getString("battle.82"),param1.gold));
         }
         var _loc3_:String = _loc2_.join("、");
         this.awardLabel.text = _loc3_;
      }
      
      public function setGainEquip(param1:GameResultModel) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this.gainEquip)
         {
            if(Boolean(param1.equip) && param1.equip.length > 0)
            {
               _loc2_ = int(param1.equip.length);
               _loc3_ = 0;
               while(_loc3_ < _loc2_)
               {
                  this.gainEquip.addItem(param1.equip[_loc3_]);
                  _loc3_++;
               }
            }
         }
      }
   }
}

