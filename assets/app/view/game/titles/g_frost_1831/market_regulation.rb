# frozen_string_literal: true

module View
  module Game
    module GFrost1831
      class MarketRegulation < Snabberb::Component
        needs :game

        HAMMER = '/icons/frost_1831/hammer.svg'

        def render
          header = h(:tr, [h(:th, 'Criterion'), *@game.class::REGULATION_SETTINGS.map { |setting| h(:th, setting) }])

          h(:div, { style: { marginBottom: '1rem' } }, [
            h(:h3, 'Market Regulation'),
            h(:div, { style: { overflowX: 'auto' } }, [
              h(:table, [
                h(:thead, [header]),
                h(:tbody, @game.regulations.keys.map { |regulation| render_row(regulation) }),
              ]),
            ]),
          ])
        end

        private

        def render_row(regulation)
          title = @game.regulation_title(regulation)
          name = @game.locked_regulation?(regulation) ? "#{title} 🔒" : title
          current = @game.regulation_value(regulation)

          cells = @game.class::REGULATION_SETTINGS.each_index.map do |index|
            render_cell(@game.regulation_effect(regulation, index), index == current)
          end
          h(:tr, [h(:td, { style: { fontWeight: 'bold' } }, name), *cells])
        end

        def render_cell(text, active)
          return h(:td, text) unless active

          content = h(:div, { style: { display: 'flex', alignItems: 'center', justifyContent: 'center' } }, [
            h(:span, { style: { flex: '1', textAlign: 'center' } }, text),
            h(:img, { attrs: { src: HAMMER, width: '20', height: '20' }, style: { margin: '0 6px' } }),
          ])
          h(:td, { style: { border: '2px solid #4a90d9', fontWeight: 'bold' } }, [content])
        end
      end
    end
  end
end
