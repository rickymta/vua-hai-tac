package challenge.mvc.view.ui
{
   import flash.text.TextFormat;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   
   public class MemberItem extends UISprite
   {
      
      private var rankNumTF:Label;
      
      private var playerNameTF:Label;
      
      private var dynamicTF:Label;
      
      private var guildTF:Label;
      
      private var groupTF:Label;
      
      public var userID:int;
      
      public var level:int;
      
      public var uname:String;
      
      public var guild_id:int;
      
      public var guild_name:String;
      
      private var textformat:TextFormat;
      
      private var sexURL:String;
      
      private var sexBitmap:AutoLoadBmp;
      
      public function MemberItem()
      {
         super();
         this.rankNumTF = addChild(new Label("",TextFormatLib.format_0xFFFFFF_12px_center,[FilterLib.glow_0x272727],false)) as Label;
         this.rankNumTF.x = -8;
         this.rankNumTF.width = 48;
         this.rankNumTF.height = 20;
         this.playerNameTF = addChild(new Label("",TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727],false)) as Label;
         this.playerNameTF.x = 40;
         this.playerNameTF.width = 100;
         this.playerNameTF.height = 20;
         this.dynamicTF = addChild(new Label("",TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727],false)) as Label;
         this.dynamicTF.x = 128;
         this.dynamicTF.width = 100;
         this.dynamicTF.height = 20;
         this.guildTF = addChild(new Label("",TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727],false)) as Label;
         this.guildTF.x = 225;
         this.guildTF.width = 90;
         this.guildTF.height = 20;
         addChild(this.guildTF);
         this.groupTF = addChild(new Label("",TextFormatLib.format_0xFFED89_12px_center,[FilterLib.glow_0x272727],false)) as Label;
         this.groupTF.x = 326;
         this.groupTF.width = 40;
         this.groupTF.height = 20;
         this.sexBitmap = addChild(new AutoLoadBmp()) as AutoLoadBmp;
         this.sexBitmap.x = 35;
         this.sexBitmap.y = -3;
      }
      
      public function setValues(param1:int, param2:int, param3:String, param4:String, param5:String, param6:int, param7:int, param8:String, param9:String) : void
      {
         this.userID = param1;
         this.guild_id = param2;
         this.guild_name = param3;
         this.uname = param5;
         this.level = param6;
         this.sexURL = param9;
         this.rankNumTF.text = String(param7);
         this.sexBitmap.setUrl(param9);
         switch(param7)
         {
            case 1:
               this.textformat = TextFormatLib.format_0xE400FF_12px_center;
               break;
            case 2:
               this.textformat = TextFormatLib.format_0xFF0000_12px_center;
               break;
            case 3:
               this.textformat = TextFormatLib.format_0xFF6600_12px_center;
               break;
            default:
               this.textformat = TextFormatLib.format_0xFFED89_12px_center;
         }
         this.playerNameTF.defaultTextFormat = this.textformat;
         this.playerNameTF.text = param5;
         this.dynamicTF.defaultTextFormat = this.textformat;
         this.dynamicTF.text = param4;
         this.guildTF.defaultTextFormat = this.textformat;
         this.guildTF.text = param3;
         this.groupTF.defaultTextFormat = this.textformat;
         this.groupTF.text = param8;
      }
   }
}

